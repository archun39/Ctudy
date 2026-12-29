#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#define endl '\n'
using namespace std;


vector<string> words;
int N;

bool cmp(string A, string B){
    if(A.length() == B.length()) {
        return A < B;
    }
    else return A.length() < B.length();
}


int input(){
    cin >> N;
    words = vector<string> (N);
    for (int i = 0; i < N; i++){
        cin >> words[i];
    }
    return 0;
}

void print(){
    for(int i = 0; i < words.size(); i++){
        cout << words[i] << endl;
    }
}
int main(){
    input();
    sort(words.begin(), words.end(), cmp);
    words.erase(unique(words.begin(), words.end()), words.end());
    print();
    return 0;
}