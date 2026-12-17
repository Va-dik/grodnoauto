part of '../pages/create_new_application_with_car_page.dart';

class _VehicleSelector extends StatelessWidget {
  const _VehicleSelector({required this.selectedCar});

  final GarageCar? selectedCar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Выберите автомобиль',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        if (selectedCar != null)
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              title: Text(
                selectedCar!.displayName.isEmpty
                    ? 'Автомобиль'
                    : selectedCar!.displayName,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                [
                  if (selectedCar!.vin?.trim().isNotEmpty == true)
                    'VIN: ${selectedCar!.vin}',
                  if (selectedCar!.engineDetails.isNotEmpty)
                    selectedCar!.engineDetails,
                  if (selectedCar!.year != null) selectedCar!.year.toString(),
                ].join(' · '),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: const Color(0xFF989AAB)),
              ),
              trailing: const Icon(Icons.check),
            ),
          )
        else
          const Text('Автомобиль не выбран'),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateNewApplicationPage(),
              ),
            ),
            child: Text(
              'Другой автомобиль',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFFFFFFFF),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
