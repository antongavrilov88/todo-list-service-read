package main

import (
	"log"
	"net/http"
)

func main() {
	http.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("read ok"))
	})
	log.Println("read service on :8091")
	log.Fatal(http.ListenAndServe(":8091", nil))
}
