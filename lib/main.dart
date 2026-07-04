import 'package:flutter/material.dart';
import 'package:valids_ui_kit/valids_ui_kit.dart';

void main() {
  runApp(const ValidsShowcaseApp());
}

class ValidsShowcaseApp extends StatelessWidget {
  const ValidsShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Valids UI Kit Showcase',
      theme: ValidsTheme.lightTheme,
      home: const ShowcasePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ShowcasePage extends StatefulWidget {
  const ShowcasePage({super.key});

  @override
  State<ShowcasePage> createState() => _ShowcasePageState();
}

class _ShowcasePageState extends State<ShowcasePage> {
  bool _switchValue = false;
  bool _checkboxValue = false;
  String _radioValue = 'Opção 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ValidsAppBar(
        title: 'Valids UI Kit Showcase',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(ValidsSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Tipografia'),
            Text('H1 - Título Principal', style: ValidsTypography.h1),
            Text('H2 - Subtítulo', style: ValidsTypography.h2),
            Text('H3 - Título de Seção', style: ValidsTypography.h3),
            Text('Corpo de texto padrão para parágrafos.', style: ValidsTypography.body),
            Text('Legenda ou texto auxiliar.', style: ValidsTypography.caption),
            
            const ValidsSeparator(),
            
            _buildSectionTitle('Botões'),
            Wrap(
              spacing: ValidsSpacing.sm,
              runSpacing: ValidsSpacing.sm,
              children: [
                ValidsButton(
                  label: 'Primary',
                  onPressed: () {},
                ),
                ValidsButton(
                  label: 'Secondary',
                  variant: ValidsButtonVariant.secondary,
                  onPressed: () {},
                ),
                ValidsButton(
                  label: 'Outline',
                  variant: ValidsButtonVariant.outline,
                  onPressed: () {},
                ),
                ValidsButton(
                  label: 'Ghost',
                  variant: ValidsButtonVariant.ghost,
                  onPressed: () {},
                ),
                ValidsButton(
                  label: 'Com Ícone',
                  icon: Icons.send,
                  onPressed: () {},
                ),
                ValidsButton(
                  label: 'Carregando',
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
            ),
            
            const ValidsSeparator(),
            
            _buildSectionTitle('Ícones e Seleção'),
            Row(
              children: [
                ValidsIconButton(
                  icon: Icons.favorite,
                  onPressed: () {},
                  variant: ValidsIconButtonVariant.ghost,
                ),
                ValidsIconButton(
                  icon: Icons.share,
                  onPressed: () {},
                  variant: ValidsIconButtonVariant.primary,
                ),
                const SizedBox(width: ValidsSpacing.md),
                ValidsSwitch(
                  value: _switchValue,
                  onChanged: (val) => setState(() => _switchValue = val),
                ),
                const SizedBox(width: ValidsSpacing.md),
                ValidsCheckbox(
                  value: _checkboxValue,
                  label: 'Aceito os termos',
                  onChanged: (val) => setState(() => _checkboxValue = val ?? false),
                ),
              ],
            ),
            
            _buildSectionTitle('Radio Group'),
            ValidsRadioGroup<String>(
              groupValue: _radioValue,
              direction: Axis.horizontal,
              options: [
                ValidsRadioOption(value: 'Opção 1', label: 'Opção 1'),
                ValidsRadioOption(value: 'Opção 2', label: 'Opção 2'),
              ],
              onChanged: (val) => setState(() => _radioValue = val!),
            ),
            
            const ValidsSeparator(),
            
            _buildSectionTitle('Alertas'),
            const ValidsAlert(
              title: 'Informação',
              message: 'Este é um alerta informativo do sistema.',
              type: ValidsAlertType.info,
            ),
            const SizedBox(height: ValidsSpacing.sm),
            const ValidsAlert(
              title: 'Sucesso',
              message: 'Sua alteração foi salva com sucesso!',
              type: ValidsAlertType.success,
            ),
            const SizedBox(height: ValidsSpacing.sm),
            const ValidsAlert(
              title: 'Atenção',
              message: 'Verifique os dados antes de prosseguir.',
              type: ValidsAlertType.warning,
            ),
            
            const ValidsSeparator(),
            
            _buildSectionTitle('Chips e Feedback'),
            Wrap(
              spacing: ValidsSpacing.xs,
              children: [
                const ValidsChip(label: 'Flutter', isSelected: true),
                const ValidsChip(label: 'Design System'),
                const ValidsChip(label: 'Valids'),
                const ValidsSpinner(size: 20),
              ],
            ),
            
            const ValidsSeparator(),
            
            _buildSectionTitle('Skeleton & List Item'),
            const ValidsSkeleton(width: 200, height: 20),
            const SizedBox(height: ValidsSpacing.sm),
            ValidsListItem(
              title: 'Item de Lista',
              subtitle: 'Descrição detalhada do item',
              leading: const Icon(Icons.person, color: ValidsColors.primary),
              onTap: () {},
            ),
            ValidsListItem(
              title: 'Item Desabilitado',
              subtitle: 'Não é possível clicar aqui',
              leading: const Icon(Icons.lock, color: ValidsColors.grey400),
              isDisabled: true,
            ),
            
            const ValidsSeparator(),
            
            _buildSectionTitle('Diálogos'),
            ValidsButton(
              label: 'Abrir Diálogo',
              variant: ValidsButtonVariant.outline,
              onPressed: () {
                ValidsDialog.show(
                  context,
                  title: 'Confirmar Ação',
                  message: 'Deseja realmente visualizar todos os componentes?',
                  primaryButtonLabel: 'Sim, entendi',
                  icon: Icons.help_outline,
                );
              },
            ),
            const SizedBox(height: ValidsSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: ValidsSpacing.md),
      child: Text(
        title.toUpperCase(),
        style: ValidsTypography.caption.copyWith(
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: ValidsColors.primary,
        ),
      ),
    );
  }
}
