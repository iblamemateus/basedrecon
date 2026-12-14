# frozen_string_literal: true

require "io/console"
require "tty-prompt"
require "socket"

Dir.glob(File.join(__dir__, "modules", "**", "*.rb")).sort.each do |file|
  require file
end

module BasedRecon
  @massive_mode = false
  @pivot_registry = {}

  class << self
    attr_accessor :massive_mode

    def massive_mode?
      !!massive_mode
    end

    def pivot_ran?(klass, target)
      pivot_registry.key?(pivot_key(klass, target))
    end

    def mark_pivot_ran(klass, target)
      pivot_registry[pivot_key(klass, target)] = true
    end

    private

    def pivot_registry
      @pivot_registry ||= {}
    end

    def pivot_key(klass, target)
      host = target.to_s.strip.downcase
                   .sub(%r{\A[a-z][a-z0-9+.\-]*://}, "")
                   .split(%r{[/?#\\]})
                   .first.to_s
                   .sub(/\A.*@/, "")
                   .sub(/:\d+\z/, "")
                   .chomp(".")
      "#{klass}|#{host}"
    end
  end

  class Core
    GREENS = [
      34, 40, 46, 46, 46, 46, 46,
      120, 157, 157, 46, 40, 34, 40, 46, 46, 46,
      120, 157, 157, 46
    ].freeze

    DATA_DIR       = File.expand_path("../../data", __dir__)
    DEFAULT_BANNER = File.join(DATA_DIR, "banner.txt")

    ACCENT = "\e[38;5;78m"
    TITLE  = "\e[97m"
    DESC   = "\e[38;5;246m"
    MUTED  = "\e[38;5;242m"
    RESET  = "\e[0m"

    OPTIONS = [
      {
        title: "Individual & Identity OSINT",
        desc: "People, social profiles, emails, phones, and leaks",
        context: "individual",
        modules: [
          {
            title: "Username Recon",
            desc: "Searches for a username across 70+ main social networks",
            class_name: "UsernameFinder",
            prompt: "target username"
          },
          {
            title: "Email Footprint",
            desc: "Checks MX records, holehe account hits, GitHub commits, and data breaches",
            class_name: "EmailFootprint",
            prompt: "target email"
          },
          {
            title: "Phone Lookup",
            desc: "Extracts carrier, burner risk, spam DBs, and deep dorks",
            class_name: "PhoneLookup",
            prompt: "phone number (e.g. +5511999999999)"
          },
          {
            title: "GitHub Leaker",
            desc: "Extracts real author names and hidden emails from push events",
            class_name: "Github",
            prompt: "target GitHub username"
          }
        ]
      },
      {
        title: "Corporate & Brand Intel",
        desc: "Companies, partners (QSA), cloud tenants, and buckets",
        context: "corporate",
        modules: [
          {
            title: "CNPJ Corporate (BR)",
            desc: "Retrieves partners (QSA), share capital, and federal status",
            class_name: "CNPJRecon",
            prompt: "target CNPJ"
          },
          {
            title: "Corporate Identity",
            desc: "Maps official RDAP owner and DMARC policy",
            class_name: "CorporateIdentity",
            prompt: "target company domain (e.g. company.com)"
          },
          {
            title: "Admin Panel Search on Website",
            desc: "Search for admin pages using two wordlists (quick and complete)",
            class_name: "AdminFinder",
            prompt: "URL Target (e.g https://example.com)"
          },
          {
            title: "ORG Dorks Generator",
            desc: "Interactive TTY selector for organization search dorks (docs, configs, logins, subdomains)",
            class_name: "DorksTemplates",
            prompt: "target domain (e.g. company.com)"
          },
          {
            title: "CMS & WAF Technology Inspector",
            desc: "[ACTIVE] CMS & WAF/CDN detection, and OWASP headers",
            class_name: "WebInspector",
            prompt: "target URL"
          },
          {
            title: "Massive Complete Recon",
            desc: "[AUTO] Full OSINT pipeline + Live Local HTML Report Server",
            class_name: "MassiveRecon",
            prompt: "target domain (e.g. company.com)"
          }
        ]
      },
      {
        title: "Network & Infrastructure",
        desc: "IPs, DNS, subdomains, ports, CVEs, WAF, and BSSIDs",
        context: "network",
        modules: [
          {
            title: "Domain & Subdomains",
            desc: "Maps DNS records (A, MX, NS, SPF/TXT) and subdomains",
            class_name: "DomainRecon",
            prompt: "target domain (e.g. company.com)"
          },
          {
            title: "Shodan Host Recon",
            desc: "Enumerates open ports, services, CVEs, and Nmap Active Scan",
            class_name: "ShodanHost",
            prompt: "target IP or host"
          },
          {
            title: "IP Geolocation & ASN",
            desc: "Extracts physical coordinates, ISP, and BGP ASN details",
            class_name: "IPGeolocate",
            prompt: "target IP"
          },
          {
            title: "BSSID / MAC Inspector",
            desc: "Identifies hardware vendor (OUI) and MAC address properties from a BSSID",
            class_name: "BssidTracker",
            prompt: "target BSSID (e.g. 00:11:22:33:44:55)"
          },
          {
            title: "Fast Web Vuln Scanner",
            desc: "[ACTIVE] Server fingerprint, CVE lookup & CORS check",
            class_name: "VulnSpider",
            prompt: "target URL (e.g. https://example.com)"
          }
        ]
      },
      {
        title: "Metadata & File Forensics",
        desc: "Extracts hidden EXIF, author, and GPS data from files",
        context: "metadata",
        direct_module: {
          class_name: "Metadata",
          prompt: "local file path"
        }
      },
      {
        title: "API Key Manager",
        desc: "Configure optional third-party API keys (Shodan)",
        context: "utils",
        direct_module: {
          class_name: "ApiKeyManager",
          prompt: nil
        }
      }
    ].freeze

    PROMPT = TTY::Prompt.new(
      active_color: :green,
      help_color: :bright_black,
      interrupt: :signal
    )

    def self.run_program
      loop do
        clear_screen
        display_banner("main")
        puts ""
        render_menu("MAIN MENU // BASEDRECON", OPTIONS, exit_title: "Exit")
        puts wrap_line("  #{MUTED}Tip: select [1-5], 'console' for interactive mode, or [0] to exit.#{RESET}")

        begin
          input = ask_option("main")

          if %w[console --c -c --console].include?(input.downcase)
            Console.start
            next
          elsif input == "0"
            puts "\n  #{ACCENT}[*] Exiting BasedRecon...#{RESET}"
            break
          end

          choice = parse_choice(input, OPTIONS)
          unless choice
            puts "  \e[31m[-] Invalid option '#{input}'.#{RESET}"
            sleep 0.8
            next
          end

          if choice[:direct_module]
            ctx = choice[:context] || "utils"
            clear_screen
            display_banner(ctx)
            execute_module(choice[:direct_module], ctx)
          else
            open_submenu(choice)
          end
        rescue Interrupt
          puts ""
          break if PROMPT.yes?("  \e[31m[-]#{RESET} Keyboard Interrupt! Are you sure you want to exit?", default: false)
        end
      end
    end

    private

    class << self
      def open_submenu(category)
        loop do
          clear_screen
          display_banner(category[:context])
          puts ""
          render_menu(category[:title], category[:modules], exit_title: "Back")

          input = ask_option(category[:context])
          break if %w[0 99 back].include?(input.downcase)

          mod_choice = parse_choice(input, category[:modules])
          unless mod_choice
            puts "  \e[31m[-] Invalid option '#{input}'.#{RESET}"
            sleep 0.8
            next
          end

          execute_module(mod_choice, category[:context])
        end
      end

      def execute_module(mod_config, context_name)
        klass = Object.const_get(mod_config[:class_name])

        target = if mod_config[:prompt]
          label = "\n  #{ACCENT}basedrecon#{RESET} (\e[91m#{context_name}#{RESET}) [\e[96m#{mod_config[:prompt]}#{RESET}]>"
          PROMPT.ask(label) do |q|
            q.required(true, "  \e[31m[!] Target cannot be empty!#{RESET}")
            q.modify(:strip)
          end
        end

        target ? klass.new(target).run : klass.new.run
      rescue NameError
        puts "  \e[31m[-] Module class '#{mod_config[:class_name]}' is not available yet.#{RESET}"
      rescue StandardError => e
        puts "  \e[31m[-] Module error: #{e.message}#{RESET}"
      ensure
        pause_screen
      end

      def ask_option(context_name)
        label = "\n  #{ACCENT}basedrecon#{RESET} (\e[91m#{context_name}#{RESET})>"
        PROMPT.ask(label) { |q| q.modify(:strip) }.to_s
      end

      def parse_choice(input, list)
        return nil unless input.match?(/\A\d+\z/)

        idx = input.to_i - 1
        idx >= 0 ? list[idx] : nil
      end

      def render_menu(title, items, exit_title:)
        puts "  #{ACCENT}\e[1m#{title}#{RESET}"
        puts "  #{MUTED}#{'-' * [title.length, cols - 4].min}#{RESET}"

        items.each_with_index do |item, idx|
          puts "  #{ACCENT}#{idx + 1})#{RESET} #{TITLE}#{item[:title]}#{RESET}"
          desc = plain(item[:desc])
          puts wrap_line("     #{DESC}#{desc}#{RESET}") unless desc.empty?
        end

        puts ""
        puts "  #{ACCENT}0)#{RESET} #{TITLE}#{exit_title}#{RESET}"
      end

      def display_banner(context = "main")
        banner_file = File.join(DATA_DIR, "#{context}.txt")
        banner_file = DEFAULT_BANNER unless File.exist?(banner_file)
        return puts("  \e[33m[!] Banner file not found at: #{banner_file}#{RESET}") unless File.exist?(banner_file)

        lines = File.readlines(banner_file, chomp: true, encoding: "UTF-8").map(&:rstrip)

        if context == "main"
          art_lines = lines.reject { |l| l.include?("=[") }
          max_len = [art_lines.map(&:length).max.to_i, 1].max

          lines.each do |line|
            if line.include?("=[")
              clean = plain(line)
              puts wrap_line("  #{DESC}#{clean}#{RESET}") unless clean.empty?
            elsif cols >= max_len + 4
              colored = line.chars.map.with_index do |c, i|
                "\e[38;5;#{GREENS[[i * GREENS.size / max_len, GREENS.size - 1].min]}m#{c}"
              end.join
              puts "  #{colored}#{RESET}"
            end
          end
        else
          max_len = [lines.map { |l| plain(l).length }.max.to_i, 1].max
          lines.each do |line|
            vis = plain(line)
            next if vis.empty?

            if cols >= max_len + 4
              puts "  #{ACCENT}#{line}#{RESET}"
            elsif vis.length < cols - 4
              puts wrap_line("  #{ACCENT}#{vis}#{RESET}")
            end
          end
        end
      end

      def plain(str)
        str.to_s.gsub(/\e\[[0-9;]*m/, "").strip
      end

      def cols
        w = IO.console&.winsize&.last.to_i
        w = ENV["COLUMNS"].to_i if w <= 0
        w > 0 ? w : 80
      rescue StandardError
        80
      end

      def wrap_line(colored_str)
        max_w = [cols - 2, 20].max
        words = plain(colored_str).split(/\s+/)
        return colored_str if words.empty?

        prefix = colored_str[/\A\s*(\e\[[0-9;]*m)*/] || ""
        color = colored_str.include?(DESC) ? DESC : ""
        current = +""
        out = []

        words.each do |word|
          candidate = current.empty? ? word : "#{current} #{word}"
          if candidate.length <= max_w
            current = candidate
          else
            out << "#{prefix}#{color}#{current}#{RESET}"
            current = word
          end
        end
        out << "#{prefix}#{color}#{current}#{RESET}" unless current.empty?
        out.join("\n")
      end

      def clear_screen
        Gem.win_platform? ? system("cls") : system("clear")
      end

      def pause_screen
        if $stdin&.tty?
          PROMPT.keypress("  #{MUTED}Press [ENTER] to return...#{RESET}", keys: [:return])
        else
          print "  #{MUTED}Press [ENTER] to return...#{RESET}"
          $stdout.flush
          $stdin&.gets
        end
      rescue StandardError
        return nil
      end
    end
  end
end