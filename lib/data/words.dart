class WordData {
  static const Map<String, List<String>> categories = {
    'Food': ['Pizza', 'Sushi', 'Burger', 'Pasta', 'Taco', 'Salad', 'Steak', 'Pancake', 'Waffle', 'Omelette'],
    'Animals': ['Lion', 'Elephant', 'Giraffe', 'Tiger', 'Penguin', 'Dolphin', 'Kangaroo', 'Panda', 'Zebra', 'Wolf'],
    'Objects': ['Table', 'Chair', 'Lamp', 'Laptop', 'Watch', 'Umbrella', 'Mirror', 'Backpack', 'Camera', 'Guitar'],
    'Technology': ['Internet', 'Software', 'Robot', 'Satellite', 'Microchip', 'Battery', 'Screen', 'Keyboard', 'Mouse', 'Router'],
    'Vehicles': ['Car', 'Bicycle', 'Airplane', 'Boat', 'Train', 'Helicopter', 'Motorcycle', 'Submarine', 'Bus', 'Truck'],
    'Nature': ['Mountain', 'River', 'Forest', 'Desert', 'Ocean', 'Waterfall', 'Island', 'Volcano', 'Cave'],
    'Jobs': ['Doctor', 'Teacher', 'Engineer', 'Artist', 'Chef', 'Pilot', 'Firefighter', 'Farmer', 'Scientist', 'Lawyer'],
    'Sports': ['Soccer', 'Basketball', 'Tennis', 'Baseball', 'Golf', 'Swimming', 'Boxing', 'Skiing', 'Cycling', 'Volleyball'],
    'Places': ['Paris', 'London', 'Tokyo', 'New York', 'Rome', 'Sydney', 'Moscow'],
    'Clothing': ['Shirt', 'Pants', 'Dress', 'Jacket', 'Shoes', 'Hat', 'Scarf', 'Gloves', 'Socks', 'Skirt'],
    'Household items': ['Fridge', 'Sofa', 'Bed', 'Oven', 'Clock', 'Towels', 'Brush', 'Kettle', 'Toaster', 'Iron'],
    'Emotions': ['Happy', 'Sad', 'Angry', 'Surprised', 'Fearful', 'Excited'],
    'Colors': ['Red', 'Blue', 'Green', 'Yellow', 'Orange', 'Purple', 'Pink', 'Brown', 'Black', 'White'],
    'Numbers': ['One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine', 'Ten']
  };

  static List<String> getAllWords() {
    return categories.values.expand((element) => element).toList();
  }
}
