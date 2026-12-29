#include <iostream>
#include <cmath>
using namespace std;

const int MAX = 301;
int score[MAX] = {0};
int dp[MAX] = {0};
int n;

void input(){
    cin >> n;
    for(int i = 1; i <= n; i++){
        cin >> score[i];
    }
}

int sol(int n){
    if(n == 0) return 0;
    if(n == 1) return dp[1] = score[1];
    if(n == 2) return dp[2] = score[1] + score[2];
    if(dp[n] != 0) return dp[n];
    dp[n] = score[n] + max(sol(n-2), sol(n-3) + score[n-1]);
    return dp[n];
}

int main(){
    input();
    cout << sol(n);
    return 0;
}