class Node
  attr_accessor :left_child, :right_child, :data

  def initialize(data)
    @left_child = nil 
    @right_child = nil
    @data = data
  end
end 

def pre_order_traversal(node)
  return if node.nil?
  
  puts node.data
  in_order_traversal(node.left_child)
  in_order_traversal(node.right_child)
end

def in_order_traversal(node)
  return if node.nil?
  
  in_order_traversal(node.left_child)
  puts node.data
  in_order_traversal(node.right_child)
end

def post_order_traversal(node)
  return if node.nil?

  in_order_traversal(node.left_child)
  in_order_traversal(node.right_child)
  puts node.data
end

def search_node(data, node)
  return if node.nil?
  return true if node.data == data
  
  puts node.data
  search_node(data, node.left_child) if node.data > data
  search_node(data, node.right_child) if node.data < data
end

def main()
  root = Node.new(1)
  root.left_child = Node.new(0)
  root.right_child = Node.new(2)
  root.right_child.right_child = Node.new(3)


  puts "Starting out"
  # Traversals
  puts "pre_order_traversal"
  pre_order_traversal(root)

  puts "in_order_traversal"
  in_order_traversal(root)

  puts "post_order_traversal"
  post_order_traversal(root)

  puts "Search"
  puts search_node(3, root)
end

main() if __FILE__ == $0
