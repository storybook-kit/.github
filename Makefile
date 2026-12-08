.PHONY: verify

# The profile links only public repositories of this organization that exist and the Story Shelf demo, and carries no email address.
verify:
	./scripts/check-profile.sh
