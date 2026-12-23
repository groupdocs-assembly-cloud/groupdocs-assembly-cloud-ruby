# GroupDocs.Assembly Cloud Ruby SDK

This repository contains GroupDocs.Assembly Cloud SDK for Ruby source code. This SDK has been developed to help you get started with using our document assembly REST API: build reports and documents from Microsoft Office, OpenDocument, email and text templates using XML or JSON data, and save them as PDF, HTML, images and many other formats.

## Installation

A gem of groupdocs_assembly_cloud is available at [rubygems.org](https://rubygems.org). You can install it with:

```shell
gem install groupdocs_assembly_cloud
```    

To add dependency to your app copy following into your Gemfile and run `bundle install`:

```ruby
gem 'groupdocs_assembly_cloud', '~> 26.12'
```

### Create an account
Creating an account is very simple. Go to Dashboard to create a free account.
We’re using Single Sign On across our websites, therefore, if you already have an account with our services, you can use it to also access the [Dashboard](https://dashboard.groupdocs.cloud).

### Create an API client app
Before you can make any requests to GroupDocs Cloud API you need to get a Client Id and a Client Secret. This will be used to invoke GroupDocs Cloud API. You can get it by creating a new [Application](https://dashboard.groupdocs.cloud/applications).

## Assemble document

The template and the data are sent in the request, nothing is read from or written to storage.

```ruby
# Load the gem
require 'groupdocs_assembly_cloud'

# Get your clientId and clientSecret at https://dashboard.groupdocs.cloud (free registration is required).
client_id = "XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX"
client_secret = "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"

# Create instance of the API class
apiInstance = GroupDocsAssemblyCloud::AssembleApi.from_keys(client_id, client_secret)

# Prepare request. The extension of the template file name tells the template format
template = File.open("template.docx", "rb")
report_data = File.read("data.json")
request = GroupDocsAssemblyCloud::AssembleDocumentDirectRequest.new("pdf", template, report_data, "en-US")

# Assemble
result = apiInstance.assemble_document_direct(request)

puts("Document assembled: " + (result.length).to_s)
```

## Assemble document using cloud storage

```ruby
# Load the gem
require 'groupdocs_assembly_cloud'

# Get your clientId and clientSecret at https://dashboard.groupdocs.cloud (free registration is required).
client_id = "XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX"
client_secret = "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"

# Create instances of the APIs
fileApi = GroupDocsAssemblyCloud::FileApi.from_keys(client_id, client_secret)
assembleApi = GroupDocsAssemblyCloud::AssembleApi.from_keys(client_id, client_secret)

# Upload template to cloud storage
file = File.open("template.docx", "rb")
fileApi.upload_file(GroupDocsAssemblyCloud::UploadFileRequest.new("templates/template.docx", file))

# Prepare assemble options
options = GroupDocsAssemblyCloud::AssembleOptions.new
options.template_file_info = GroupDocsAssemblyCloud::TemplateFileInfo.new
options.template_file_info.file_path = "templates/template.docx"
options.save_format = "pdf"
options.report_data = File.read("data.json")
options.output_path = "reports/report.pdf"

# With output_path the document is saved to storage and the result describes the saved file in JSON.
# Without output_path the result is the document itself.
result = assembleApi.assemble_document(GroupDocsAssemblyCloud::AssembleDocumentRequest.new(options))

puts("Document assembled: " + File.read(result.path))

# Download result
response = fileApi.download_file(GroupDocsAssemblyCloud::DownloadFileRequest.new("reports/report.pdf", nil))
puts("Downloaded " + (response.length).to_s + " bytes")

```

## Upgrading from version 21.1 and earlier

Version 26.12 has the same structure as the other GroupDocs Cloud SDKs for Ruby, which changes the public interface:

| Before | Now |
| --- | --- |
| `AssemblyApi.new(api_client)` | `AssembleApi`, `InfoApi`, `FileApi`, `FolderApi` and `StorageApi`, created with `from_keys(app_sid, app_key)` or `from_config(config)` |
| `config.api_key['app_sid']` and `config.api_key['api_key']` | `Configuration.new(app_sid, app_key)` |
| `AssembleOptions.new(:TemplateFileInfo => ...)` | `AssembleOptions.new` and its attributes, e.g. `options.save_format = "pdf"` |
| `FileFormatsResponse`, `FormatCollection` | `FormatsResult` |
| Dependencies `faraday ~> 0.14` and `mimemagic ~> 0.3.2` | `faraday ~> 1.10`, `addressable`, `logger` (`mimemagic` was removed from RubyGems) |

## Licensing
GroupDocs.Assembly Cloud Ruby SDK licensed under [MIT License](LICENSE).

## Resources
+ [**Website**](https://www.groupdocs.cloud)
+ [**Product Home**](https://products.groupdocs.cloud/assembly)
+ [**Documentation**](https://docs.groupdocs.cloud/assembly)
+ [**Free Support Forum**](https://forum.groupdocs.cloud/c/assembly)
+ [**Blog**](https://blog.groupdocs.cloud/categories/groupdocs.assembly-cloud-product-family/)

## Contact Us
Your feedback is very important to us. Please feel free to contact us using our [Support Forums](https://forum.groupdocs.cloud/c/assembly).
