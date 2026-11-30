# Quiz: Azure for Beginners

Twelve questions across the three classes. Answers at the bottom.

## Class 1

1. What is the relationship between a subscription, a resource group and a resource?
2. What does `az group delete --yes --no-wait` do?
3. Why is the CLI better than clicking in the portal for repeated work?

## Class 2

4. What is Azurite?
5. Why is the Azurite account key safe to publish in a course?
6. What is the difference between a container and a blob?
7. What does `docker compose down -v` remove that `down` alone does not?

## Class 3

8. Why must a storage account name be unique across the whole world?
9. What does `--static-website` turn on?
10. Where do the files go when you upload to `$web`?
11. Which command shows you the website URL?
12. What is the last command of every class, and why?

## Answers

1. A subscription holds billing; a resource group holds related resources; a resource is the thing itself.
2. Deletes the group and everything inside it, without waiting for the result.
3. It is repeatable, scriptable and reviewable in a pull request.
4. Microsoft's local storage emulator for Blob, Queue and Table storage.
5. It is a well-known fake key for a local emulator, and it unlocks nothing real.
6. A container groups blobs; a blob is a file.
7. The stored data volume.
8. It becomes part of a public DNS name.
9. Static website hosting on the storage account.
10. A container named `$web` that Azure serves as a website.
11. `az storage account show --query "primaryEndpoints.web"`.
12. The cleanup command, so nothing is left billing.
