extensions = Dir['../openalext/AL*.txt'].map do |filename| File.basename(filename, '.txt') end

extensions.each do |extension|
  filename = '../openalext/' + extension + '.txt'
  new_filename = './' + extension + '.md'

  text = open(filename).read

  if text['Contributors'] and text['Contact'] and text['Contact']
    text = text.gsub(/^([A-Z])/, '### \1')
  end

  lines = text.split("\n")
  pre = false
  text = ''
  lines.each do |line|
    if pre and line.strip.length == 0
      text += "\n"
    else
      new_pre = line.start_with? '    '

      if !pre and new_pre
        text += "<pre>\n"
      elsif !new_pre and pre
        extra_nl = text.end_with? "\n"
        
        text = text[0..-2] if extra_nl
        text += "</pre>\n"
        text += "\n" if extra_nl
      end

      text += line.gsub('<', '&lt;').gsub('>', '&gt;') + "\n"
      pre = new_pre
    end
  end
  text += "</pre>" if pre

  (extensions - [extension]).each do |sub_extension|
    text = text.gsub(/(#{sub_extension})/i, '<a href="../wiki/\1">\1</a>')
  end

  file = File.open(new_filename, 'w')
  file << text
  file.close
end
