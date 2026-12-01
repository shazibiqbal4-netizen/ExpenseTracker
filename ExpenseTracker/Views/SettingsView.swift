//
//  SettingsView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 18/11/2026.
//


import SwiftUI

struct SettingsView: View {
    @State private var selectedCurrency = ""
    @State private var notificationsEnabled = false

    var body: some View {


        NavigationStack {
            

            VStack(spacing: 25){
                NavigationLink(destination: MyProfileView()) {
                    
                    
                    HStack(spacing: 20) {
                        
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 60))
                            .foregroundStyle(.blue)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            
                            Text("My Profile")
                                .font(.headline)
                                .bold()
                                .foregroundStyle(Color.black)
                            
                            Text("View and edit your profile")
                                .font(.subheadline)
                                .foregroundStyle(Color.black)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.black)
                            .font(.headline)
                    }
                    
                    .padding()
                    .frame(maxWidth: .infinity , minHeight: 100)
                    .background(Color.gray.opacity(0.20))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                .buttonStyle(.plain)

                VStack {

                    Text("Currency")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(.black)

                    Picker("Select Currency", selection: $selectedCurrency) {

                        Text("PKR").tag("PKR")

                        Text("USD").tag("USD")

                        Text("EUR").tag("EUR")
                    }
                    .bold()
                    .pickerStyle(.segmented)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.20))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                
                VStack(alignment: .leading, spacing: 15) {

                    HStack(spacing: 15) {

                        Image(systemName: "bell.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(.blue)

                        VStack(alignment: .leading, spacing: 5) {

                            Text("Notifications")
                                .font(.headline)
                                .foregroundStyle(.black)

                            Text("Manage your app notifications")
                                .font(.subheadline)
                                .foregroundStyle(.gray)
                        }

                        Spacer()
                    }

                    Toggle("Enable Notifications", isOn: $notificationsEnabled)
                        .foregroundStyle(.black)
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                
                NavigationLink(destination: PrivacySecurityView(viewModel: TransactionViewModel())) {
                    
                    HStack(spacing: 20){
                        Image(systemName: "lock.shield")
                            .font(.system(size: 50))
                            .foregroundStyle(.blue)
                        
                        VStack(alignment: .leading, spacing: 5){
                            Text("Privacy & Security")
                                .bold()
                            
                            Text("Keep Your data safe and secure")
                                .font(.subheadline)
                        }
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.black)
                            .font(.headline)
                        
                        
                    }
                    .padding()
                    .frame(maxWidth:.infinity , minHeight: 100)
                    .background(Color.gray.opacity(0.20))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                }
                .buttonStyle(.plain)
                
                
                NavigationLink(destination: AboutView()) {
                    HStack(spacing:20){
                        Image(systemName: "info.circle.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(.blue)
                        
                        VStack(alignment: .leading , spacing: 10 ){
                            Text("About App")
                                .bold()
                            
                            Text("App information and version detail")
                                .font(.subheadline)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.black)
                            .font(.headline)
                        
                    }
                    .padding()
                    .frame(maxWidth: .infinity , minHeight: 100)
                    .background(Color.gray.opacity(0.20))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                }
                .buttonStyle(.plain)
                
                
            }
            .padding(.horizontal)
            .padding(.top, 0)
             Spacer()
            .frame(maxWidth: .infinity , maxHeight: .infinity)
            .appBackground()

            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Settings")
                        .foregroundStyle(.black)
                        .font(.title)
                        .bold()
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
