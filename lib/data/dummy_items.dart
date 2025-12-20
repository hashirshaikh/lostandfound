import '../models/lost_found_item.dart';


final List<LostFoundItem> dummyItems = List.generate(7, (index) {
  return LostFoundItem(
    title: 'Black Lenovo Laptop',
    location: 'Library, 2nd Floor',
    date: 'July ${index + 1}, 2025',
    author: 'Student ${index + 1}',
    category: 'Electronics / Laptop',
    isFound: index % 2 == 0,
    contact: '+918286326956'
  );
});