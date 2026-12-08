# frozen_string_literal: true

require_relative 'lib/proscenium/ui/version'

Gem::Specification.new do |spec|
  spec.name        = 'proscenium-ui'
  spec.version     = Proscenium::UI::VERSION
  spec.authors     = ['Joel Moss']
  spec.email       = ['joel@developwithstyle.com']
  spec.homepage    = 'https://proscenium.rocks'
  spec.summary     = 'A full featured UI library for Rails.'
  spec.license     = 'MIT'
  spec.required_ruby_version = '>= 3.4.0'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://github.com/joelmoss/proscenium-ui'
  spec.metadata['changelog_uri'] = 'https://github.com/joelmoss/proscenium-ui/releases'
  spec.metadata['rubygems_mfa_required'] = 'true'
  # Proscenium installs package.json's dependencies for this gem (`bundle exec proscenium install`).
  spec.metadata['proscenium.dependencies'] = 'true'

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    # config/props.css: lib/proscenium/ui/form/index.css imports it; the rest of config/ is the
    # demo app's.
    Dir['{lib}/**/*', 'config/props.css', 'MIT-LICENSE', 'README.md', 'package.json']
  end

  # phonelib and countries are optional: only the tel field uses them, and it checks for them when
  # it loads (lib/proscenium/ui/form/fields/tel.rb). Apps that use `tel_field` add both themselves.
  spec.add_dependency 'literal', '~> 1.9'
  spec.add_dependency 'proscenium', '>= 0.26'
  spec.add_dependency 'proscenium-phlex', '~> 0.8'
  spec.add_dependency 'rails', ['>= 8.0.0', '< 9.0']
end
