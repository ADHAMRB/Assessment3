

class Bookmodel {
  List<dynamic> books;

  Bookmodel({required this.books});

  factory Bookmodel.fromJson(List jswon){
    var pr = jswon.map(
      (products) {
      return Book(
      id: products["id"], 
      imageUrl: products["imageUrl"], 
      price: products["price"], 
      rate: products["rate"]
      );
    },).toList();
    return Bookmodel(books:pr);
    
  }
}

class Book {
  final int id;
  final String imageUrl;
  final double price;
  final double rate;

  Book({required this.id, required this.imageUrl, required this.price, required this.rate});
  
}