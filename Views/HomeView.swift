//
//  ContentView.swift
//  DuMa
//
//  Created by Kyky on 10/03/26.
//

import SwiftUI

struct HomeView: View {
    @State private var budgetManager = BudgetManager()
    @State private var showingAddView = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.1)
                        .ignoresSafeArea()
                    
                    VStack {
                        LinearGradient(colors: [.dumaGreen, .gray.opacity(0)], startPoint: .top, endPoint: .bottom)
                            .frame(height: 450)
                            .ignoresSafeArea(edges: .top)
                        
                        Spacer()
                    }
                
                VStack(alignment: .leading, spacing: 20) {
                    Text("Hi,")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    
                    HStack {
                        VStack(alignment: .leading) {
                            HStack {
                                Image(systemName: "wallet.bifold")
                                Text("Total Balance")
                            }.font(.subheadline)
                            Text("Rp \(Int(budgetManager.totalBalance))")
                                .font(.title2).bold()
                        }
                        Spacer()
                        Divider()
                            .frame(height: 82)
                            .background(Color.gray.opacity(0.3))
                        Spacer().frame(width: 30)
                        VStack(alignment: .leading) {
                            HStack {
                                Image(systemName: "arrow.up")
                                Text("Expenses")
                            }.font(.subheadline)
                            Text("Rp \(Int(budgetManager.totalExpenses))")
                                .font(.title2).bold().foregroundColor(.red)
                        }
                        Spacer().frame(width: 30)
                    }
                    .padding()
        
                    VStack {
                        HStack {
                            Image(systemName: "chart.pie")
                            Text("Monthly Budget").bold()
                            Spacer()
                        }
                        
                        ZStack {
                            Circle()
                                .stroke(lineWidth: 15)
                                .opacity(0.2)
                                .foregroundColor(.gray)
                            
                            Circle()
                                .trim(from: 0.0, to: CGFloat(budgetManager.remainingBudget / budgetManager.monthlyBudget))
                                .stroke(style: StrokeStyle(lineWidth: 15, lineCap: .round, lineJoin: .round))
                                .foregroundColor(Color.dumaGreen.opacity(1))
                                .rotationEffect(Angle(degrees: 270.0))
                            
                            VStack {
                                Text("Remaining").foregroundColor(.gray)
                                Text("Rp \(Int(budgetManager.remainingBudget))")
                                    .font(.title3).bold()
                            }
                        }
                        .frame(height: 150)
                        .padding(.vertical)
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 15) {
                        Text("Latest Transactions")
                            .font(.headline)
                            .padding(.top, 20)
                            .padding(.horizontal, 20)
                        
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(budgetManager.transactions) { tx in
                                    HStack(alignment: .center, spacing: 12) {
                                        Image(systemName: tx.iconName)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 25, height: 25)
                                            .foregroundColor(.black)
                                        
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(tx.title)
                                                .font(.body)
                                                .fontWeight(.semibold)
                                            
                                            Text(tx.desc)
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Spacer()
                                        
                                        VStack(alignment: .trailing, spacing: 2) {
                                            Text("\(tx.type == .income ? "+" : "-")Rp\(Int(tx.amount))")
                                                .fontWeight(.bold)
                                                .foregroundColor(tx.type == .income ? .green : .red)
                                            
                                            Text(tx.date.formatted(date: .abbreviated, time: .shortened))                          .font(.system(size: 10))
                                                    .foregroundColor(.gray)
                                        }
                                    }
                                    .padding(.horizontal, 20)
                                    
                                    Divider()
                                        .padding(.horizontal, 20)
                                }
                            }
                            .padding(.bottom, 10)
                        }
                        .frame(height: 200)
                    }
                    .background(Color.white)
                    .cornerRadius(20)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 100)
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
//                        Button(action: { showingAddView = true }) {
//                            Image(systemName: "plus")
//                                .font(.title.weight(.semibold))
//                                .padding()
//                                .background(Color.dumaGreen.opacity(1))
//                                .foregroundColor(.white)
//                                .clipShape(Circle())
//                                .padding()
//                        }
                        NavigationLink(destination: AddTransactionView(budgetManager: budgetManager)) {
                            Image(systemName: "plus")
                                .font(.title.weight(.semibold))
                                .padding()
                                .background(Color.dumaGreen)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                                .padding()
                        }
                    }
                }
            }
//            .sheet(isPresented: $showingAddView) {
//                AddTransactionView(budgetManager: budgetManager)
//            }
        }
    }
}

#Preview {
    HomeView()
}
