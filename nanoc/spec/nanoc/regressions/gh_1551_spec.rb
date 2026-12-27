# frozen_string_literal: true

describe 'GH-1551', :site, :stdio do
  it 'reads a cached item as text after its extension becomes textual' do
    File.write('nanoc.yaml', "text_extensions: ['html']\n")
    File.write('content/style.css', 'body {}')
    File.write('content/index.html', 'initial')
    File.write('Rules', <<~RULES)
      compile '/index.html' do
        filter :erb
        write '/index.html'
      end
      compile '/style.css' do
        write '/style.css'
      end
    RULES
    Nanoc::CLI.run(['compile'])

    File.write('nanoc.yaml', "text_extensions: ['html', 'css']\n")
    Nanoc::CLI.run(['compile'])
    File.write('content/index.html', '<%= @items["/style.css"].compiled_content %>')
    Nanoc::CLI.run(['compile'])

    expect(File.read('output/index.html')).to eq('body {}')
  end
end
