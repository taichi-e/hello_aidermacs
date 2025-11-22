#!/usr/bin/env ruby
# -*- coding: utf-8 -*-

TASK_FILE = 'tasks.txt'

def add_task(task)
  File.open(TASK_FILE, 'a') { |f| f.puts task }
  puts "タスクを追加しました: #{task}"
end

def list_tasks
  unless File.exist?(TASK_FILE)
    puts "タスクはありません"
    return
  end

  tasks = File.readlines(TASK_FILE).map(&:chomp)
  if tasks.empty?
    puts "タスクはありません"
  else
    tasks.each_with_index do |t, idx|
      puts "[#{idx + 1}] #{t}"
    end
  end
end

def delete_task(index)
  unless File.exist?(TASK_FILE)
    puts "タスクはありません"
    return
  end

  tasks = File.readlines(TASK_FILE).map(&:chomp)
  if index < 1 || index > tasks.size
    puts "無効な番号です: #{index}"
    return
  end

  removed = tasks.delete_at(index - 1)
  File.open(TASK_FILE, 'w') { |f| f.puts tasks }
  puts "タスクを削除しました: #{removed}"
end

# コマンドライン引数を解析
command = ARGV.shift

case command
when 'add'
  task = ARGV.join(' ')
  if task.empty?
    puts "タスク内容が指定されていません。"
  else
    add_task(task)
  end
when 'list'
  list_tasks
when 'delete'
  idx_str = ARGV.first
  if idx_str.nil? || !(idx_str =~ /^\d+$/)
    puts "削除したいタスク番号を指定してください。例: ruby todo.rb delete 2"
  else
    delete_task(idx_str.to_i)
  end
else
  puts "使い方: ruby todo.rb [add|list|delete] [task]"
end
