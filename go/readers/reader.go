package reader

import (
	"bufio"
	"fmt"
	"os"
)

type Reader struct {
	file             *os.File
	scanner          *bufio.Scanner
	lines            []string
	linesLen         int64
	lineIdx          int64
	reachedEndOfFile bool
}

func NewReader(filepath string) (*Reader, error) {
	if filepath == "" {
		return nil, fmt.Errorf("Filename is empty")
	}
	r := &Reader{}

	file, err := os.Open(filepath)
	if err != nil {
		return nil, err
	}
	r.file = file

	scanner := bufio.NewScanner(r.file)
	r.scanner = scanner

	return r, nil
}

func (r *Reader) ReadNextLine() (string, bool) {
	if r.reachedEndOfFile {
		return r.readFromBuffer()
	} else {
		return r.readFromFile()
	}
}

func (r *Reader) readFromBuffer() (string, bool) {
	if r.lineIdx >= r.linesLen {
		return "", false
	}

	text := r.lines[r.lineIdx]
	r.lineIdx++
	return text, true
}

func (r *Reader) readFromFile() (string, bool) {
	if !r.scanner.Scan() {
		r.file.Close()
		r.reachedEndOfFile = true
		return "", false
	}

	text := r.scanner.Text()
	r.lines = append(r.lines, text)
	r.linesLen++
	return text, true
}

func (r *Reader) readToCompletion() {
	for true {
		_, ok := r.readFromFile()
		if !ok {
			break
		}
	}
}

func (r *Reader) GetAllLines() []string {
	if !r.reachedEndOfFile {
		r.readToCompletion()
	}

	return r.lines
}
