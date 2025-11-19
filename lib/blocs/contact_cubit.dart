import 'package:bloc/bloc.dart';
import '../models/contact_model.dart';

class ContactCubit extends Cubit<List<Contact>> {
  ContactCubit() : super([]);

  void addContact(String name, String phone, String email) {
    final newContact = Contact(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      phone: phone,
      email: email,
    );
    emit([...state, newContact]);
  }

  void removeContact(String id) {
    emit(state.where((contact) => contact.id != id).toList());
  }
}
