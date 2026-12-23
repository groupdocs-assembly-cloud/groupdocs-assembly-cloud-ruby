require './lib/groupdocs_assembly_cloud/version'

Gem::Specification.new do |s|
  s.name        = 'groupdocs_assembly_cloud'
  s.version     = GroupDocsAssemblyCloud::VERSION
  s.platform    = Gem::Platform::RUBY
  s.license     = 'MIT'
  s.summary     = 'GroupDocs.Assembly Cloud Ruby SDK'
  s.description = 'Ruby gem for communicating with the GroupDocs.Assembly Cloud API'
  s.author      = 'GroupDocs'
  s.email       = 'support@groupdocs.cloud'
  s.homepage    = 'https://products.groupdocs.cloud/assembly/ruby'
  s.metadata    = { 'source_code_uri' => 'https://github.com/groupdocs-assembly-cloud/groupdocs-assembly-cloud-ruby' }

  s.add_runtime_dependency 'faraday', '~> 1.10'
  s.add_runtime_dependency 'addressable', '~> 2.8.0', '>= 2.8.0'
  s.add_runtime_dependency 'logger', '~> 1.5'
  
  s.add_development_dependency 'minitest', '~> 5.11', '>= 5.11.3'

  s.files         = Dir['lib/**/*.rb']
  s.require_paths = ['lib']
  s.required_ruby_version = '>= 2.6'
end
