#include <iostream>
#include <algorithm>
using namespace std;

int dp[1000001] = {0}; 

int sol(int x){
    if(x == 1) return 0;
    if(dp[x] != 0) return dp[x];

    dp[x] = sol(x-1) + 1;                               // 1 빼기는 항상 가능
    if(x%3 == 0) dp[x] = min(dp[x], sol(x/3) + 1);
    if(x%2 == 0) dp[x] = min(dp[x], sol(x/2) + 1);      // else 없음

    return dp[x];
}

int main(){
    int n;
    cin >> n;

    dp[1] = 0;

    for(int i = 1; i <= 1000001; i++){
        sol(i);
    }

    cout << dp[n];

    return 0;
}