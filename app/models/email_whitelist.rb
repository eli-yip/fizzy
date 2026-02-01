class EmailWhitelist
  DEFAULT_PATH = Rails.root.join("config/email_whitelist.txt")

  class << self
    def enabled?
      path.exist?
    end

    def allowed?(email_address)
      return true unless enabled?

      normalized = email_address.to_s.strip.downcase
      emails.include?(normalized)
    end

    private
      def path
        Pathname.new(ENV.fetch("EMAIL_WHITELIST_PATH", DEFAULT_PATH))
      end

      def emails
        @emails ||= load_emails
      end

      def load_emails
        return Set.new unless path.exist?

        path.readlines.map { |line| line.strip.downcase }.reject(&:blank?).to_set
      end
  end
end
