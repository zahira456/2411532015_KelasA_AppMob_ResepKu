
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resepku/providers/settings_provider.dart';
import 'package:resepku/providers/favorite_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final favorite = context.read<FavoriteProvider>();

    if (favorite.count == 0) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus semua favorit?'),
        content: Text(
          'Semua ${favorite.count} resep favorit akan dihapus. '
          'Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus semua'),
          ),
        ],
      ),
    );

    if (!context.mounted) return;
    if (confirmed != true) return;

    await favorite.clear();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Semua favorit berhasil dihapus'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final favorite = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Mode gelap'),
            value: settings.isDark,
            onChanged: settings.setDark,
          ),

          SwitchListTile(
            secondary: const Icon(Icons.grid_view),
            title: const Text('Tampilan grid'),
            subtitle: const Text(
              'Daftar resep ditampilkan dalam dua kolom',
            ),
            value: settings.isGrid,
            onChanged: settings.setGrid,
          ),

          const Divider(),

          ListTile(
            leading: const Icon(
              Icons.delete_sweep_outlined,
              color: Colors.red,
            ),
            title: const Text('Hapus semua favorit'),
            subtitle: Text(
              '${favorite.count} resep favorit tersimpan',
            ),
            enabled: favorite.count > 0,
            onTap: () => _confirmClear(context),
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Pengaturan tersimpan di HP'),
            subtitle: Text(
              'Pilihan tetap ada walaupun aplikasi ditutup.',
            ),
          ),
        ],
      ),
    );
  }
}
