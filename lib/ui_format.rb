# frozen_string_literal: true

module UiFormat
  RED_BG = "\e[41;97m"
  RESET  = "\e[0m"
  DIM    = "\e[90m"
  CYAN   = "\e[96m"
  GREEN  = "\e[92m"
  YELLOW = "\e[93m"

  def critical_badge(text)
    "#{RED_BG} #{text} #{RESET}"
  end

  def hint(text)
    "#{DIM}    ↳ #{text}#{RESET}"
  end

  def pivot_divider
    puts "\n#{DIM}#{'─' * 62}#{RESET}"
  end

  def interactive_input?
    return false if defined?(BasedRecon) && BasedRecon.massive_mode?
    return false if $stdin.nil? || $stdin.closed?
    return true if $stdin.tty?

    $stdin == STDIN && !$stdin.eof?
  rescue IOError
    return false
  end

  def pivot_already_ran?(class_name, target)
    return false unless defined?(BasedRecon) && BasedRecon.respond_to?(:pivot_ran?)

    BasedRecon.pivot_ran?(class_name, target)
  end

  def mark_pivot_ran(class_name, target)
    return unless defined?(BasedRecon) && BasedRecon.respond_to?(:mark_pivot_ran)

    BasedRecon.mark_pivot_ran(class_name, target)
  end
end

