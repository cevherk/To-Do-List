require 'yaml'

class TodoList
  FILE_PATH = 'todo_list.yml'

  attr_reader :items

  def initialize
    load
  end

  def add_item(content)
    raise ArgumentError, 'Content cannot be empty' if content.nil? || content.strip.empty?

    item = Item.new(content.strip)
    @items << item
    save
    item
  end

  private

  def save
    File.write(FILE_PATH, @items.to_yaml)
  end

  def load
    if File.exist?(FILE_PATH)
      data = YAML.safe_load(File.read(FILE_PATH), permitted_classes: [Item, Time])
      @items = data.is_a?(Array) ? data : []
    else
      @items = []
    end
  end
end

class Item
  attr_accessor :content, :date

  def initialize(content)
    @content = content
    @date = Time.now
  end

  def to_s
    formatted_date = @date.respond_to?(:strftime) ? @date.strftime('%Y-%m-%d %H:%M') : @date.to_s
    "#{@content} (#{formatted_date})"
  end
end

todo_list = TodoList.new
command = ARGV[0]

case command
when '-a'
  content = ARGV[1]
  if content.nil? || content.strip.empty?
    puts 'Error: Please provide a task content.'
    puts 'Usage: ruby todo_list.rb -a "Content"'
    exit 1
  end

  item = todo_list.add_item(content)
  puts "#{item.content} was added to the todo list"
when '-l'
  if todo_list.items.empty?
    puts 'Todo list is empty'
  else
    todo_list.items.each_with_index do |item, index|
      puts "#{index + 1}. #{item}"
    end
  end
else
  puts 'Undefined command'
  puts 'Usage:'
  puts '  ruby todo_list.rb -a "Content"  # Add a new item'
  puts '  ruby todo_list.rb -l            # List all items'
  exit 1
end
