#!/usr/bin/env bash

echo 'json<<MY_SUPER_SPECIAL_DELIMETER_I_MEAN_WHO_KNOWS_WHATS_IN_PACKAGE_NAMES' >> $GITHUB_OUTPUT

export GIT_AUTHOR_NAME="${GIT_AUTHOR_NAME:-violinist-bot}"
export GIT_AUTHOR_EMAIL="${GIT_AUTHOR_EMAIL:-violinistdevio@gmail.com}"
export GIT_COMMITTER_NAME="${GIT_COMMITTER_NAME:-violinist-bot}"
export GIT_COMMITTER_EMAIL="${GIT_COMMITTER_EMAIL:-violinistdevio@gmail.com}"

docker run -e GIT_AUTHOR_NAME -e GIT_AUTHOR_EMAIL -e GIT_COMMITTER_NAME -e GIT_COMMITTER_EMAIL -e ALTERNATE_COMPOSER_PATH -e REPO_TOKEN -e LICENCE_KEY -e USER_TOKEN -e PROJECT_URL -e USE_CLOSE_NO_LONGER_RELEVANT -e COMPOSER_AUTH ghcr.io/violinist-dev/update-check-runner:$1-multi-composer-$2 >> $GITHUB_OUTPUT
exit_code=$?
echo -e "\n" >> $GITHUB_OUTPUT
echo 'MY_SUPER_SPECIAL_DELIMETER_I_MEAN_WHO_KNOWS_WHATS_IN_PACKAGE_NAMES' >> $GITHUB_OUTPUT

if [ "$exit_code" -ne 0 ]; then
  echo "::error::The update job exited with status code $exit_code. See the json output of this step for details (for example an expired or invalid token)."
fi

exit $exit_code
