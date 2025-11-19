import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/contact_cubit.dart';
import '../models/contact_model.dart';
import '../widgets/contact_card.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  void _addContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Tambah Kontak'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Nama')),
            TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Nomor HP')),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && phoneController.text.isNotEmpty) {
                context.read<ContactCubit>().addContact(
                  nameController.text,
                  phoneController.text,
                  emailController.text,
                );
                nameController.clear();
                phoneController.clear();
                emailController.clear();
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kontak')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addContactDialog(context),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<ContactCubit, List<Contact>>(
        builder: (context, contacts) {
          if (contacts.isEmpty) {
            return const Center(child: Text('Belum ada kontak'));
          }
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              return ContactCard(
                contact: contact,
                onDelete: () => context.read<ContactCubit>().removeContact(contact.id),
              );
            },
          );
        },
      ),
    );
  }
}
