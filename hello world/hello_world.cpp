#include <iostream>
#include <vector>
#include <string>
using namespace std;

vector<string> words;
bool cmp(string A, string B){
    if(A.length() == B.length()) {
        return A < B;
    }
    else return A.length() < B.length();
}


int input(){
    cin >> N;
    for (int i = 0; i < N; i++){
        cin >> words[i];
    }
}

int sol(){

}

int main(){
    input();
    sort(words.begin(), words.end(), cmp);
    return 0;
}