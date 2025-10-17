import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/presentation/screens/home/cubit/newsapi_cubit.dart';
import 'package:news/data/models/newsmodel.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Apple News"),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) => NewsapiCubit(context),
        child: BlocBuilder<NewsapiCubit, NewsapiState>(
          builder: (context, state) {
            if (state is ViewAllList) {
              final List<Article> articles = state.data.articles ?? [];

              return ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];
                  return Card(
                    margin:EdgeInsets.all(8),
                    child: ListTile(
                      leading: article.urlToImage != null
                          ? Image.network(
                              article.urlToImage!,
                              width: 80,
                              fit: BoxFit.cover,
                            )
                          :Icon(Icons.image),
                      title: Text(article.title ?? "No Title"),
                      subtitle: Text(
                        article.description ?? "No Description",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              );
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
