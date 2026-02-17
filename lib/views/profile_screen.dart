import 'package:flutter/material.dart';
import 'package:profile_buddy/constants/Constants.dart';
import 'package:provider/provider.dart';
import '../view_models/profile_view_model.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // ViewModel access
    final viewModel = Provider.of<ProfileViewModel>(context);
    
    return Scaffold(
      appBar: AppBar(title: Text('MVVM Profile Test'),),
      backgroundColor: Colors.lightGreenAccent,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(Constants.smallHeight),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (viewModel.isLoading) 
            const CircularProgressIndicator() 
            else 
            CircleAvatar(
              radius: Constants.profilePictureCircleRadius,
              backgroundColor: Colors.blueGrey,
              backgroundImage: viewModel.user.imageUrl != null 
              ? NetworkImage(viewModel.user.imageUrl!)
              : null,
              child: viewModel.user.imageUrl == null
              ? Icon(Icons.person, size: Constants.profilePictureCircleRadius, color: Colors.white,)
              : null,
            ),
            SizedBox(height: Constants.smallHeight),
            Text("Name: ${viewModel.user.name}",
            style: TextStyle(fontSize: Constants.smallHeight, fontWeight: FontWeight.bold),),
            SizedBox(height: Constants.smallHeight),
            Text(
              viewModel.isLoading ? "Fetching data from server..." : "Server status: Connected",
              style: TextStyle(color: viewModel.isLoading ? Colors.orange : Colors.green)
            ),
            SizedBox(height: Constants.smallHeight+Constants.smallHeight,),
            SizedBox(
              width: double.infinity,
              height: Constants.profilePictureCircleRadius,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                onPressed: viewModel.isLoading ? null : () => viewModel.fetchUserFromServer(), 
                child: Text("FETCH DATA FROM API", style: TextStyle(color: Colors.white, fontSize: Constants.mediumFontSize),)),
            ),
            SizedBox(height: Constants.smallHeight,),

            // Button for error tasting - NEGATIVE TESTING 
            TextButton(
              onPressed: () {
                try {
                  viewModel.updateUrl("");
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("QA Catch: ${e.toString()}"))
                  );
                }
              }, 
              child: Text("Test Empty URL Error (Local)")),
            // ElevatedButton(
            //   onPressed: () {
            //     try
            //     {
            //       viewModel.updateUrl("https://upload.wikimedia.org/wikipedia/sr/thumb/3/3c/%D0%A4%D0%B8%D1%84%D0%B8_%D0%B8_%D1%86%D0%B2%D0%B5%D1%82%D0%BD%D0%BE_%D0%B4%D1%80%D1%83%D1%88%D1%82%D0%B2%D0%BE.jpg/960px-%D0%A4%D0%B8%D1%84%D0%B8_%D0%B8_%D1%86%D0%B2%D0%B5%D1%82%D0%BD%D0%BE_%D0%B4%D1%80%D1%83%D1%88%D1%82%D0%B2%D0%BE.jpg");
            //     } catch (e)
            //     {
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         SnackBar(content: Text("Error: ${e.toString()}"))
            //       );
            //     }
            //   }, child: Text("Change picture"))
          ],
        ),)
      ),
    );
  }
}