module IceCube
  module I18n

    if RUBY_VERSION < '2.7'
      def self.t(*args)
        backend.t(*args)
      end

      def self.l(*args)
        backend.l(*args)
      end
    else
      def self.t(...)
        backend.t(...)
      end

      def self.l(...)
        backend.l(...)
      end
    end

    def self.backend
      @backend
    end

    def self.detect_backend!
      require 'i18n'
      ::I18n.load_path += Dir[File.expand_path('../../../config/locales/*{rb,yml}', __FILE__)]
      @backend = ::I18n
    rescue LoadError
      require 'ice_cube/null_i18n'
      @backend = NullI18n
    end
  end
end
