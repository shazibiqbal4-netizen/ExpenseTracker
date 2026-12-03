//
//  MyProfileView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 25/11/2026.
//

import SwiftUI

struct MyProfileView: View {
//    @State private var fullName = ""
//    @State private var email = ""
//    @State private var phoneNumber = ""
    @State private var fullName = UserDefaults.standard.string(forKey: "fullName") ?? ""
    @State private var email = UserDefaults.standard.string(forKey: "email") ?? ""
    @State private var phoneNumber = UserDefaults.standard.string(forKey: "phoneNumber") ?? ""
    
    var body: some View {
        NavigationStack{
            VStack(spacing:15){
                TextField("Full Name", text: $fullName)
                    .textInputAutocapitalization(.words)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(Color.black)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay{
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.black.opacity(0.7), lineWidth: 1)
                    }
            
                TextField("E-Mail", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(Color.black)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay{
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.black.opacity(0.7), lineWidth: 1)
                    }
            
                TextField("Ph No", text: $phoneNumber)
                    .keyboardType(.phonePad)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(Color.black)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay{
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.black.opacity(0.7), lineWidth: 1)
                    }
                
                HStack{
                    
                    Button{
                        UserDefaults.standard.set(fullName, forKey: "fullName")
                        UserDefaults.standard.set(email, forKey: "email")
                        UserDefaults.standard.set(phoneNumber, forKey:"phoneNumber")
                    } label: {
                        Text("Save")
                            .padding()
                            .bold()
                            .foregroundStyle(Color.white)
                            .background(Color.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                    }
                }
                
                .frame(maxWidth: .infinity , alignment: .leading)
                
            }
            .padding()
            .frame(maxHeight: .infinity, alignment: .top)
            .appBackground()
            
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Profile View")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.black)
                        
                        
                }
            }
        }
    }
}

#Preview {
    MyProfileView()
}
