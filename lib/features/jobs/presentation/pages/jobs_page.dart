import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/i18n/l10n_ext.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/ui/skeleton.dart';
import '../../../employees/domain/entities/employee.dart';
import '../../../employees/domain/repositories/employees_repository.dart';
import '../../../employees/presentation/providers/employees_providers.dart';
import '../providers/jobs_notifier.dart';

/// Catálogo de puestos de la organización.
class JobsPage extends ConsumerWidget {
  const JobsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobsAsync = ref.watch(jobsProvider);
    final families = ref.watch(jobFamiliesProvider).value ?? const [];
    final familyNames = {for (final family in families) family.id: family.name};
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(onCreate: () => showCreateJobDialog(context, ref)),
                const SizedBox(height: 20),
                Expanded(
                  child: jobsAsync.when(
                    loading: () => const Column(
                      children: [
                        SkeletonBox(height: 68, borderRadius: 12),
                        SizedBox(height: 10),
                        SkeletonBox(height: 68, borderRadius: 12),
                      ],
                    ),
                    error: (error, _) => Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(context.l10n.jobsError),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () => ref.invalidate(jobsProvider),
                            child: Text(context.l10n.retry),
                          ),
                        ],
                      ),
                    ),
                    data: (jobs) {
                      if (jobs.isEmpty) {
                        return Center(
                          child: Text(
                            context.l10n.jobsEmpty,
                            style: theme.textTheme.bodyMedium,
                          ),
                        );
                      }
                      return Container(
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurface
                              : AppColors.lightSurface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: theme.colorScheme.outline),
                          boxShadow: isDark
                              ? AppShadows.premiumDark
                              : AppShadows.premiumLight,
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            if (constraints.maxWidth >= 720) {
                              return _JobsTable(
                                jobs: jobs,
                                familyNames: familyNames,
                              );
                            }
                            return _JobsList(
                              jobs: jobs,
                              familyNames: familyNames,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.jobsTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                context.l10n.jobsSubtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Material(
            color: Colors.transparent,
            child: Ink(
              height: 42,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.indigo, AppColors.violet],
                ),
              ),
              child: InkWell(
                onTap: onCreate,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.add_rounded,
                        size: 17,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        context.l10n.newJob,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _JobsTable extends StatelessWidget {
  const _JobsTable({required this.jobs, required this.familyNames});

  final List<Job> jobs;
  final Map<String, String> familyNames;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    Widget cell(String text, int flex, {bool header = false}) => Expanded(
      flex: flex,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: header ? 10.5 : 13,
          fontWeight: header ? FontWeight.w600 : FontWeight.w500,
          letterSpacing: header ? 1.1 : 0,
          color: header ? secondary : null,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Row(
            children: [
              cell(context.l10n.jobTitle.toUpperCase(), 4, header: true),
              cell(context.l10n.jobCode.toUpperCase(), 2, header: true),
              cell(context.l10n.jobFamily.toUpperCase(), 4, header: true),
            ],
          ),
        ),
        Divider(height: 1, color: theme.colorScheme.outline),
        for (var i = 0; i < jobs.length; i++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                cell(jobs[i].title, 4),
                cell(jobs[i].code.isEmpty ? '—' : jobs[i].code, 2),
                cell(
                  jobs[i].jobFamilyId == null
                      ? '—'
                      : familyNames[jobs[i].jobFamilyId] ?? '—',
                  4,
                ),
              ],
            ),
          ),
          if (i < jobs.length - 1)
            Divider(
              height: 1,
              color: theme.colorScheme.outline.withValues(alpha: 0.5),
            ),
        ],
      ],
    );
  }
}

class _JobsList extends StatelessWidget {
  const _JobsList({required this.jobs, required this.familyNames});

  final List<Job> jobs;
  final Map<String, String> familyNames;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: jobs.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final job = jobs[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.35,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.colorScheme.outline),
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.indigo.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.work_outline_rounded,
                  size: 17,
                  color: AppColors.indigo,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if (job.code.isNotEmpty) job.code,
                        if (job.jobFamilyId != null)
                          familyNames[job.jobFamilyId] ?? '',
                      ].where((value) => value.isNotEmpty).join(' · '),
                      style: TextStyle(fontSize: 11, color: secondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Abre el formulario de alta de puesto.
Future<void> showCreateJobDialog(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final familiesAsync = ref.read(jobFamiliesProvider);
  final families = familiesAsync.value ?? const <JobFamily>[];
  if (familiesAsync.isLoading) {
    await ref.read(jobFamiliesProvider.future);
  }
  final available = ref.read(jobFamiliesProvider).value ?? families;
  if (!context.mounted) return;
  if (available.isEmpty) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.selectJobFamily)));
    return;
  }

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final formKey = GlobalKey<FormState>();
      final title = TextEditingController();
      final code = TextEditingController();
      final description = TextEditingController();
      final minSalary = TextEditingController();
      final maxSalary = TextEditingController();
      String? familyId;
      var saving = false;
      String? error;
      Map<String, String> fieldErrors = const {};

      return StatefulBuilder(
        builder: (context, setState) {
          Future<void> submit() async {
            if (!(formKey.currentState?.validate() ?? false)) return;
            setState(() {
              saving = true;
              error = null;
              fieldErrors = const {};
            });
            try {
              await ref
                  .read(createJobProvider.notifier)
                  .create(
                    CreateJobParams(
                      jobFamilyId: familyId!,
                      title: title.text.trim(),
                      code: code.text.trim(),
                      description: description.text.trim().isEmpty
                          ? null
                          : description.text.trim(),
                      minSalary: minSalary.text.trim().isEmpty
                          ? null
                          : minSalary.text.trim(),
                      maxSalary: maxSalary.text.trim().isEmpty
                          ? null
                          : maxSalary.text.trim(),
                    ),
                  );
              if (!dialogContext.mounted) return;
              Navigator.of(dialogContext).pop();
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(l10n.jobCreated)));
            } catch (e) {
              if (!context.mounted) return;
              setState(() {
                saving = false;
                error = e is ApiException ? e.message : l10n.couldNotCreateJob;
                fieldErrors = e is ApiException
                    ? e.details
                    : const <String, String>{};
              });
            }
          }

          return Dialog(
            insetPadding: const EdgeInsets.all(24),
            backgroundColor: Theme.of(context).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.createJobTitle,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.close,
                            onPressed: () =>
                                Navigator.of(dialogContext).maybePop(),
                            icon: const Icon(Icons.close_rounded, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _Label(l10n.jobFamily),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        isExpanded: true,
                        decoration: InputDecoration(
                          hintText: l10n.selectJobFamily,
                          errorText: fieldErrors['job_family_id'],
                        ),
                        items: [
                          for (final family in available)
                            DropdownMenuItem(
                              value: family.id,
                              child: Text(family.name),
                            ),
                        ],
                        onChanged: saving
                            ? null
                            : (value) => setState(() => familyId = value),
                        validator: (value) =>
                            value == null ? l10n.required : null,
                      ),
                      const SizedBox(height: 14),
                      _Label(l10n.jobTitle),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: title,
                        enabled: !saving,
                        decoration: InputDecoration(
                          hintText: l10n.jobTitle,
                          errorText: fieldErrors['title'],
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? l10n.required
                            : null,
                      ),
                      const SizedBox(height: 14),
                      _Label(l10n.jobCode),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: code,
                        enabled: !saving,
                        decoration: InputDecoration(
                          hintText: 'QA-ENG',
                          errorText: fieldErrors['code'],
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? l10n.required
                            : null,
                      ),
                      const SizedBox(height: 14),
                      _Label(l10n.descriptionOptional),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: description,
                        enabled: !saving,
                        maxLines: 2,
                        decoration: InputDecoration(
                          hintText: l10n.descriptionOptional,
                          errorText: fieldErrors['description'],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Label(l10n.minSalary),
                                const SizedBox(height: 6),
                                TextFormField(
                                  controller: minSalary,
                                  enabled: !saving,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: '1000.00',
                                    errorText: fieldErrors['min_salary'],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Label(l10n.maxSalary),
                                const SizedBox(height: 6),
                                TextFormField(
                                  controller: maxSalary,
                                  enabled: !saving,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: '2000.00',
                                    errorText: fieldErrors['max_salary'],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          error!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFEF4444),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: saving
                                ? null
                                : () => Navigator.of(dialogContext).maybePop(),
                            child: Text(l10n.cancel),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 110,
                            height: 42,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                padding: EdgeInsets.zero,
                              ),
                              onPressed: saving ? null : submit,
                              child: saving
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(l10n.save),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).textTheme.bodySmall?.color,
      ),
    );
  }
}
