#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#define endl '\n'
using namespace std;

int N = 0;
vector<vector<char>> words;

void input(){
    cin >> N;
    words = vector<vector<char>>(N);
    for(int i = 0; i < N; i++){
        string tmp;
        cin >> tmp;
        for(int j = 0; j <tmp.length(); j++){
            words[i].push_back(tmp[j]);
        }
    }
}

bool isGroupWord(vector<char> word){
    word.erase(unique(word.begin(), word.end()), word.end());
    int first = word.size();
    sort(word.begin(), word.end());
    word.erase(unique(word.begin(), word.end()), word.end());
    int second = word.size();
    if(first == second) return true;
    return false;
}


int main(){
    input();
    int ans = 0;
    for(int i = 0; i < N; i++){
        if(isGroupWord(words[i])) ans++;
    }

    cout << ans;
    return 0;
}