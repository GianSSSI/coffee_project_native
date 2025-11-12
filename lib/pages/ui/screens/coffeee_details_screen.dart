import 'package:cached_network_image/cached_network_image.dart';
import 'package:coffee_project_less_packages/helpers/validation/cubit/form_validation_cubit.dart';
import 'package:coffee_project_less_packages/helpers/validation/url_checker/url_checker.dart';
import 'package:coffee_project_less_packages/pages/bloc/local_bloc/inserting/insert_local_coffee_bloc.dart';
import 'package:coffee_project_less_packages/pages/model/remote_coffee/remote_coffee.dart';
import 'package:coffee_project_less_packages/pages/ui/widgets/bottom_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class CoffeeDetailsScreen extends StatefulWidget {
  final RemoteCoffee coffee;
  const CoffeeDetailsScreen({required this.coffee, super.key});

  @override
  State<CoffeeDetailsScreen> createState() => _CoffeeDetailsScreenState();
}

class _CoffeeDetailsScreenState extends State<CoffeeDetailsScreen> {
  final TextEditingController _labelController = TextEditingController();

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final coffee = widget.coffee;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => BlocProvider(
              create: (context) => FormValidationCubit(),
              child: BottomDrawer(
                title: 'Save Coffee Info',
                content: BlocBuilder<FormValidationCubit, FormValidationState>(
                  buildWhen: (previous, current) =>
                      previous.fieldInput != current.fieldInput,
                  builder: (context, state) {
                    return Column(
                      children: [
                        Text("What should we call this coffee?"),

                        const SizedBox(height: 10),
                        TextField(
                          controller: _labelController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.brown),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            errorText: state.fieldInput.errorMessage,
                          ),
                          onChanged: (value) {
                            context.read<FormValidationCubit>().inputChanged(
                              value,
                            );
                          },
                        ),
                        const SizedBox(height: 15),

                        ElevatedButton(
                          onPressed: state.isValid
                              ? () {
                                  // context.read<InsertLocalCoffeeBloc>().add(
                                  //   InsertCoffee(
                                  //     remoteCoffee: coffee,
                                  //     label: _labelController.text,
                                  //   ),
                                  // );

                                  context.read<InsertLocalCoffeeBloc>().add(
                                    InsertCoffeeViaXml(
                                      remoteCoffee: coffee,
                                      label: _labelController.text,
                                    ),
                                  );
                                }
                              : null,
                          child: Text("Save"),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
        backgroundColor: Colors.brown,
        foregroundColor: Color.fromRGBO(223, 215, 193, 1),
        child: Icon(Icons.bookmark),
      ),
      appBar: AppBar(title: Text("Coffee Summary")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            child: Hero(
              tag: coffee.id,
              child: isValidUrl(coffee.image)
                  ? CachedNetworkImage(
                      imageUrl: coffee.image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 200,
                    )
                  : SizedBox(
                      width: double.infinity,
                      height: 200,
                      child: SvgPicture.asset(
                        'assets/svg/coffee_bean.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coffee.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Description",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    coffee.description,
                    textAlign: TextAlign.justify,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),

                  Text(
                    "Ingredients",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ...coffee.ingredients.map(
                    (ingredient) => Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Text(
                        "• $ingredient",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
