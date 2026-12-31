# frozen_string_literal: true

require_relative 'lib/nanoc/bluecloth/version'

Gem::Specification.new do |s|
  s.name        = 'nanoc-bluecloth'
  s.version     = Nanoc::Bluecloth::VERSION
  s.homepage    = 'https://nanoc.denisdefreyne.com/'
  s.summary     = 'BlueCloth filter for Nanoc'
  s.description = 'Provides a :bluecloth filter for Nanoc'
  s.author      = 'Denis Defreyne'
  s.email       = 'denis+rubygems@denis.ws'
  s.license     = 'MIT'

  s.files         = ['NEWS.md', 'README.md'] + Dir['lib/**/*.rb']
  s.require_paths = ['lib']

  s.required_ruby_version = '>= 3.2'

  s.add_dependency('bluecloth', '~> 2.2')
  s.add_dependency('nanoc-core', '~> 4.14')
  s.metadata = {
    'rubygems_mfa_required' => 'true',
    'source_code_uri' => "https://github.com/nanoc/nanoc/tree/#{s.name}-v#{s.version}/#{s.name}",
  }
end
