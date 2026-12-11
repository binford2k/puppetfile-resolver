# frozen_string_literal: true

module PuppetfileResolver
  module Models
    class PuppetSpecification
      attr_reader :name
      attr_accessor :version

      def initialize(version, implementation)
        require 'semantic_puppet'

        @name = case implementation&.downcase
                when 'openvox'
                  'OpenVox'
                else
                  'Puppet'
                end
        @version = version.nil? ? nil : ::SemanticPuppet::Version.parse(version)
      end

      def to_s
        @version.nil? ? name.to_s : "#{name}-#{version}"
      end

      def dependencies(*_)
        []
      end
    end
  end
end
