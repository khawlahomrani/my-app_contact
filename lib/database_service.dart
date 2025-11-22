class User {
  int? id;
  String name;
  String email;
  String password;

  User({this.id, required this.name, required this.email, required this.password});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
    );
  }
}

class Contact {
  int? id;
  String name;
  String phone;
  String email;
  String? address;
  int userId;

  Contact({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.address,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'user_id': userId,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
      address: map['address'],
      userId: map['user_id'],
    );
  }
}

class DatabaseService {
  final List<User> _users = [];
  final List<Contact> _contacts = [];
  int _nextUserId = 1;
  int _nextContactId = 1;
  bool _demoInitialized = false;

  DatabaseService() {
    _initializeDemoData();
  }

  void _initializeDemoData() {
    if (_demoInitialized) return;
    
    // Créer le compte démo
    _users.add(User(
      id: _nextUserId++,
      name: 'Utilisateur Démo',
      email: 'demo@example.com',
      password: 'password123',
    ));

    // Ajouter des contacts de démonstration
    _contacts.addAll([
      Contact(
        id: _nextContactId++,
        name: 'Jean Dupont',
        phone: '01 23 45 67 89',
        email: 'jean.dupont@email.com',
        address: '123 Rue de Paris, 75001 Paris',
        userId: 1,
      ),
      Contact(
        id: _nextContactId++,
        name: 'Marie Martin',
        phone: '06 12 34 56 78',
        email: 'marie.martin@email.com',
        address: '456 Avenue des Champs, 69002 Lyon',
        userId: 1,
      ),
      Contact(
        id: _nextContactId++,
        name: 'Pierre Lambert',
        phone: '07 89 12 34 56',
        email: 'pierre.lambert@email.com',
        address: '789 Boulevard Central, 13008 Marseille',
        userId: 1,
      ),
    ]);

    _demoInitialized = true;
  }

  // ========== AUTHENTIFICATION ==========
  Future<int> register(User user) async {
    await Future.delayed(Duration(milliseconds: 500));
    
    if (_users.any((u) => u.email == user.email)) {
      throw Exception('Email déjà utilisé');
    }
    
    user.id = _nextUserId++;
    _users.add(user);
    return user.id!;
  }

  Future<User?> login(String email, String password) async {
    await Future.delayed(Duration(milliseconds: 500));
    
    try {
      final user = _users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
      return user;
    } catch (e) {
      return null;
    }
  }

  Future<bool> emailExists(String email) async {
    await Future.delayed(Duration(milliseconds: 100));
    return _users.any((user) => user.email == email);
  }

  // ========== CRUD CONTACTS ==========
  Future<int> addContact(Contact contact) async {
    await Future.delayed(Duration(milliseconds: 300));
    contact.id = _nextContactId++;
    _contacts.add(contact);
    return contact.id!;
  }

  Future<List<Contact>> getContacts(int userId) async {
    await Future.delayed(Duration(milliseconds: 200));
    return _contacts
        .where((contact) => contact.userId == userId)
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  Future<int> updateContact(Contact contact) async {
    await Future.delayed(Duration(milliseconds: 300));
    final index = _contacts.indexWhere((c) => c.id == contact.id);
    if (index != -1) {
      _contacts[index] = contact;
      return 1;
    }
    return 0;
  }

  Future<int> deleteContact(int id) async {
    await Future.delayed(Duration(milliseconds: 300));
    _contacts.removeWhere((contact) => contact.id == id);
    return 1;
  }

  Future<List<Contact>> searchContacts(int userId, String query) async {
    await Future.delayed(Duration(milliseconds: 200));
    final lowerQuery = query.toLowerCase();
    return _contacts.where((contact) {
      return contact.userId == userId &&
          (contact.name.toLowerCase().contains(lowerQuery) ||
           contact.phone.contains(lowerQuery) ||
           contact.email.toLowerCase().contains(lowerQuery) ||
           (contact.address != null && contact.address!.toLowerCase().contains(lowerQuery)));
    }).toList();
  }
}