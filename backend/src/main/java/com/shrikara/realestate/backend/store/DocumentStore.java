package com.shrikara.realestate.backend.store;

import com.shrikara.realestate.backend.model.Document;
import org.springframework.content.commons.repository.ContentStore;
import org.springframework.content.rest.StoreRestResource;

@StoreRestResource(path = "documents")
public interface DocumentStore extends ContentStore<Document, String> {
}
