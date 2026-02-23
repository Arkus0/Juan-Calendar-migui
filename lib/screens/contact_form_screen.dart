import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/contacto.dart';
import '../providers/data_providers.dart';
import '../services/device_contact_service.dart';

class ContactFormScreen extends ConsumerStatefulWidget {
  final Contacto? contacto;

  const ContactFormScreen({super.key, this.contacto});

  @override
  ConsumerState<ContactFormScreen> createState() => _ContactFormScreenState();
}

class _ContactFormScreenState extends ConsumerState<ContactFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  bool _saveToDevice = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.contacto?.nombre ?? '');
    _phoneController = TextEditingController(text: widget.contacto?.telefono ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      if (_saveToDevice) {
        final messenger = ScaffoldMessenger.of(context);
        try {
          await DeviceContactService().saveContact(
            firstName: _nameController.text,
            phone: _phoneController.text,
          );
          messenger.showSnackBar(const SnackBar(content: Text('Guardado en el dispositivo')));
        } catch (e) {
          messenger.showSnackBar(SnackBar(content: Text('Error al guardar en dispositivo: $e')));
          // Continue saving in app
        }
      }

      final id = widget.contacto?.id ?? const Uuid().v4();
      final newContact = Contacto(
        id: id,
        nombre: _nameController.text,
        telefono: _phoneController.text,
      );

      if (widget.contacto == null) {
        ref.read(contactsProvider.notifier).addContacto(newContact);
      } else {
        ref.read(contactsProvider.notifier).updateContacto(newContact);
      }
      if (!mounted) return;
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contacto == null ? 'Nuevo Contacto' : 'Editar Contacto'),
        actions: [
          if (widget.contacto != null)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Eliminar contacto',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Eliminar contacto'),
                    content: const Text(
                        '¿Estás seguro de que quieres eliminar este contacto?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () {
                          ref
                              .read(contactsProvider.notifier)
                              .deleteContacto(widget.contacto!.id);
                          Navigator.pop(context); // Close dialog
                          Navigator.pop(context); // Close screen
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                        ),
                        child: const Text('Eliminar'),
                      ),
                    ],
                  ),
                );
              },
            ),
          IconButton(
            icon: const Icon(Icons.check),
            tooltip: 'Guardar contacto',
            onPressed: _save,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                label: Text.rich(
                  TextSpan(
                    text: 'Nombre ',
                    children: [
                      TextSpan(
                        text: '*',
                        style: TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ),
              keyboardType: TextInputType.name,
              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                label: Text.rich(
                  TextSpan(
                    text: 'Teléfono ',
                    children: [
                      TextSpan(
                        text: '*',
                        style: TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ),
              keyboardType: TextInputType.phone,
              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
            ),
            const SizedBox(height: 20),
            if (widget.contacto == null) // Only show option for new contacts
              SwitchListTile(
                title: const Text('Guardar también en agenda del móvil'),
                value: _saveToDevice,
                onChanged: (v) => setState(() => _saveToDevice = v),
              ),
          ],
        ),
      ),
    );
  }
}
