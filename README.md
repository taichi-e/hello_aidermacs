# Todo CLI

A tiny Ruby script that lets you add, list, and delete tasks from a plain-text file (`tasks.txt`).

## Usage

The script stores tasks in a `tasks.txt` file in the same directory.

### Add a task

```bash
ruby todo.rb add "Buy milk"
````

### List all tasks

```bash
ruby todo.rb list
```

Example output:

```
[1] Buy milk
[2] Walk the dog
```

### Delete a task

Use the number from the list to delete a specific task.

```bash
ruby todo.rb delete 1
```

## Future Improvement

- Completion flag
- Priority and due dates
- Store tasks in JSON or YAML format

