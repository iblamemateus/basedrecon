require "open-uri"
require "json"
require "digest"
require "resolv"
require "open3"
require "cgi"

class EmailFootprint
  USER_AGENT = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/104.0.0.0 Safari/537.36"

  def initialize(email)
    @email = email.strip.downcase
  end

  def run
    unless valid_email?
      puts "\e[31m[-] Invalid email format!\e[0m"
      return
    end

    puts "\e[32m\n[*] Starting Email Footprint for: #{@email}...\e[0m\n"

    check_dns_mx
    check_holehe
    check_github_commits
    check_breaches
  end

  private

  def valid_email?
    @email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end

  def command_exists?(cmd)
    ENV.fetch("PATH", "").split(File::PATH_SEPARATOR).any? do |dir|
      full = File.join(dir, cmd)
      File.executable?(full) || File.executable?("#{full}.exe")
    end
  end

  def python_has_holehe?(*python)
    _output, status = Open3.capture2e(*python, "-c", "import holehe")
    status.success?
  rescue StandardError
    return false
  end

  def holehe_command
    args = ["--only-used", "--no-color", @email]

    return ["holehe", *args] if command_exists?("holehe")

    [["py"], ["python"], ["python3"]].each do |python|
      next unless command_exists?(python.first)
      return [*python, "-m", "holehe", *args] if python_has_holehe?(*python)
    end

    return nil
  end

  def check_dns_mx
    puts "\n\e[4;37m - [1/4] DOMAIN & MAIL SERVERS (MX)\e[0m"
    domain = @email.split("@").last

    Resolv::DNS.open do |dns|
      mx_records = dns.getresources(domain, Resolv::DNS::Resource::IN::MX)
      if mx_records.any?
        mx_records.each do |mx|
          puts "\e[32m[+]\e[0m Mail Server : #{mx.exchange} (Priority: #{mx.preference})"
        end
      else
        puts "\e[31m[-]\e[0m No MX records found. Domain might not accept emails."
      end
    end
  rescue StandardError => error
    puts "\e[31m[-]\e[0m DNS lookup failed: #{error.message}"
  end

  def check_holehe
    puts "\n\e[4;37m - [2/4] REGISTERED ACCOUNTS (HOLEHE)\e[0m"
    cmd = holehe_command

    unless cmd
      puts "\e[33m[!]\e[0m 'holehe' not found. Install with: pipx install holehe (or pip install holehe)"
      return
    end

    puts "\e[90m[*] Probing public endpoints via holehe...\e[0m"
    found = []

    Open3.popen2e(*cmd) do |_stdin, stdout_err, _wait_thr|
      stdout_err.each_line do |line|
        clean = line.strip
        next unless clean.start_with?("[+]")

        site = clean.sub(/\A\[\+\]\s*/, "").split(/\s+/).first
        next if site.nil? || site.empty? || site.start_with?("Email")

        found << site
        puts "\e[32m[+]\e[0m Registered  : #{site}"
      end
    end

    if found.empty?
      puts "\e[33m[!]\e[0m No registered accounts detected (or sites rate-limited the check)."
    else
      puts "\e[32m[+]\e[0m Total Hits  : #{found.size} platforms"
    end
  rescue StandardError => error
    puts "\e[31m[-]\e[0m Holehe check failed: #{error.message}"
  end

  def check_github_commits
    puts "\n\e[4;37m - [3/4] GITHUB COMMIT LEAKS\e[0m"
    url = "https://api.github.com/search/commits?q=author-email:#{CGI.escape(@email)}&per_page=1"

    begin
      headers = {
        "User-Agent" => USER_AGENT,
        "Accept" => "application/vnd.github.cloak-preview+json"
      }
      response = URI.open(url, headers.merge(read_timeout: 5)).read
      data = JSON.parse(response)

      if data["total_count"] && data["total_count"] > 0
        item = data["items"].first
        author_name = item.dig("commit", "author", "name")
        github_login = item.dig("author", "login")
        repo_name = item.dig("repository", "full_name")

        puts "\e[32m[+]\e[0m Real Name   : #{author_name}"
        puts "\e[32m[+]\e[0m GitHub User : #{github_login ? "https://github.com/#{github_login}" : 'Unlinked'}"
        puts "\e[32m[+]\e[0m Sample Repo : https://github.com/#{repo_name}"
        puts "\e[32m[+]\e[0m Total Hits  : #{data['total_count']} commits found"
      else
        puts "\e[33m[!]\e[0m No public GitHub commits associated with this email."
      end
    rescue StandardError
      puts "\e[31m[-]\e[0m Could not query GitHub API (Rate limit or connection error)."
    end
  end

  def check_breaches
    puts "\n\e[4;37m - [4/4] DATA BREACHES (XposedOrNot)\e[0m"
    analytics_url = "https://api.xposedornot.com/v1/breach-analytics?email=#{CGI.escape(@email)}"
    begin
      response = URI.open(analytics_url, "User-Agent" => USER_AGENT, read_timeout: 8).read
      data = JSON.parse(response)

      exposed_details = data.dig("ExposedBreaches", "breaches_details")
      summary_list = data.dig("BreachesSummary", "site").to_s.split(";").reject(&:empty?)
      risk_label = data.dig("BreachMetrics", "risk", 0, "risk_label")

      if exposed_details.is_a?(Array) && exposed_details.any?
        puts "\e[31m[!]\e[0m Exposure    : Found in #{exposed_details.size} data breaches"
        puts "\e[33m[!]\e[0m Risk Level  : \e[1;97;41m[#{risk_label}]\e[0m" if risk_label && !risk_label.empty?
        leaked_types = exposed_details.flat_map { |b| b["xposed_data"].to_s.split(";") }.map(&:strip).reject(&:empty?).uniq
        if leaked_types.any?
          puts "\e[33m[!]\e[0m Leaked Data : #{leaked_types.join(', ')}"
        end

       puts "\n\e[90m[*] Breach Breakdown:\e[0m"
        sorted_breaches = exposed_details.sort_by { |b| b["breach_date"].to_s }.reverse
        max_name_len = sorted_breaches.map { |b| (b["breach"] || "Unknown").to_s.length }.max.to_i
        name_width = [[max_name_len, 8].max, 24].min
        max_display = 20
        show_all = false
        if sorted_breaches.size > max_display && $stdin.tty?
          print "    \e[33m[?]\e[0m Found #{sorted_breaches.size} breaches. List all of them? [y/N]: "
          answer = $stdin.gets&.strip&.downcase
          show_all = %w[y yes s sim].include?(answer)
        end
        to_display = show_all ? sorted_breaches : sorted_breaches.first(max_display)
        risk_labels = {
          "plaintext"   => ["Plaintext",     "\e[1;31m"],
          "easytocrack" => ["Easy To Crack", "\e[31m"],
          "hardtocrack" => ["Hard To Crack", "\e[33m"]
        }
        to_display.each do |b|
          name     = (b["breach"] || "Unknown").to_s.strip
          name_fmt = name.length > name_width ? "#{name[0...(name_width - 1)]}…" : name.ljust(name_width)
          raw_date = b["breach_date"].to_s.strip
          date_str = raw_date.empty? ? "" : " \e[90m(#{raw_date[0, 10]})\e[0m"
          leaked_fields = b["xposed_data"].to_s.split(";").map { |s| s.strip.downcase }
          has_password  = leaked_fields.any? { |f| f.include?("password") }
          pwd_risk = b["password_risk"].to_s.strip.downcase
          pwd_str  = if risk_labels.key?(pwd_risk)
                       label, color = risk_labels[pwd_risk]
                       " #{color}(password level: #{label})\e[0m"
                     elsif has_password || (!pwd_risk.empty? && pwd_risk != "unknown")
                       " \e[36m(password level: Exposed)\e[0m"
                     else
                       " \e[90m(no password leaked)\e[0m"
                     end

          puts "    \e[31m->\e[0m \e[1m#{name_fmt}\e[0m#{date_str}#{pwd_str}"
        end
        remaining = sorted_breaches.size - to_display.size
        if remaining > 0
          puts "    \e[90m... +#{remaining} more breaches not listed\e[0m"
        end
        remaining = sorted_breaches.size - to_display.size
        if remaining > 0
          puts "    \e[90m... +#{remaining} more breaches not listed\e[0m"
        end
        remaining = sorted_breaches.size - max_display
        if remaining > 0
          puts "    \e[90m... +#{remaining} more breaches omitted for readability\e[0m"
        end
      elsif summary_list.any?
        puts "\e[31m[!]\e[0m Exposure    : Found in #{summary_list.size} data breaches"
        summary_list.each_slice(4) do |group|
          puts "    \e[33m->\e[0m #{group.join(', ')}"
        end
      else
        puts "\e[32m[+]\e[0m Clean! No public breaches found for this email."
      end
    rescue OpenURI::HTTPError => error
      if error.message.include?("404")
        puts "\e[32m[+]\e[0m Clean! No public breaches found for this email."
      else
        puts "\e[31m[-]\e[0m Breach API returned: #{error.message}"
      end
    rescue StandardError => error
      puts "\e[31m[-]\e[0m Breach check error: #{error.message}"
    end
  end
end
