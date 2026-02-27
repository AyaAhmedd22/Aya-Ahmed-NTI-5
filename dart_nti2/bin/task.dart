import 'dart:io';
List<List<bool>> seats =
    List.generate(5, (int index) => List.filled(5, false));

Map<List<int>, Map<String, String>> bookings = {};

void main() {
  bool flag = true;

  while (flag) {
    displayList();
    int choice = userInput();

    switch (choice) {
      case 1:
        newBook();
       

      case 2:
        displaySeats();
  

      case 3:
        displayBookings();
       

      case 4:
        flag = false;
        print("See You Back");
     
      default:
        print("Invalid choice");
    }
  }
}

void displayList() {
  print("Press 1 to book new seat");
  print("Press 2 to display seats");
  print("Press 3 to show user data");
  print("Press 4 to exit");
}

int userInput() {
  return int.parse(stdin.readLineSync()!);
}

void newBook() {
  print("Enter row 1 to 5: ");
  int row = userInput() - 1;

  stdout.write("Enter column 1 to 5: ");
  int column = userInput() - 1;

  if (row < 0 || row >= 5 || column < 0 || column >= 5) {
    print("Invalid seat");
    return;
  }

  if (seats[row][column] == false) {
    stdout.write("Enter your name: ");
    String name = stdin.readLineSync()!;

    stdout.write("Enter your phone number: ");
    String phone = stdin.readLineSync()!;

    seats[row][column] = true;

    bookings[[row, column]] = {
      "name": name,
      "phone": phone,
    };

    print("Seat booked successfully");
  } else {
    print("Seat already booked");
  }
}

void displaySeats() {
  print("Theater Seats:");

  for (int i = 0; i < 5; i++) {
    for (int j = 0; j < 5; j++) {
      if (seats[i][j] == false) {
        stdout.write("E ");
      } else {
        stdout.write
        ("B ");
      }
    }
    print("");
  }
}

void displayBookings() {
  print("Users Booking Details:");

  if (bookings.isEmpty) {
    print("No bookings yet.");
    return;
  }

  bookings.forEach((key, value) {
    print(
        "Seat ${key[0] + 1},${key[1] + 1}: ${value['name']} - ${value['phone']}");
  });
}
