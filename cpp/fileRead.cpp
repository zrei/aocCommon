#include <fstream>
#include <iostream>
#include <string>
#include <vector>

class FileReader {
private:
    std::ifstream rfile;
    std::vector<std::string_view> lines;
    int lineCount;
    int lineIndex;
    bool hasReachedEndOfFile;

public:
    FileReader(std::string filePath) : rfile{}, lines{}, lineCount{0}, lineIndex{0}, hasReachedEndOfFile{false} {
        rfile.open(filePath);
    }

    std::pair<std::string_view, bool> ReadNextLine() {
        if (hasReachedEndOfFile) {
            return ReadLineFromBuffer();
        } else {
            return ReadLineFromFile();
        }
    }

private:
    std::pair<std::string_view, bool> ReadLineFromFile() {
        std::string line;
        if (!std::getline(rfile, line)) {
            return {std::string_view{}, false};
        }

        lineCount++;
        lines.emplace_back(line);
        return {std::string_view{line}, true};
    }

    std::pair<std::string_view, bool> ReadLineFromBuffer() {
        if (lineIndex >= lineCount) {
            return {std::string_view{}, false};
        }

        std::string_view text = lines[lineIndex];
        lineIndex++;
        return {text, true};
    }
};