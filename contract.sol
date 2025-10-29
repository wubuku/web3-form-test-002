pragma solidity ^0.8.0;

contract FormDataStore {
  struct FormSubmission {
    address submitter;
    string email;
    uint256 rating;
    string comments;
    uint256 timestamp;
  }

  FormSubmission[] public submissions;

  event FormSubmitted(
    address indexed submitter,
    string email,
    uint256 rating,
    string comments,
    uint256 timestamp
  );

  function submitForm(
    string memory _email,
    uint256 _rating,
    string memory _comments
  ) public {
    require(_rating >= 0 && _rating <= 5, "Rating must be between 0 and 5");
    submissions.push(FormSubmission({
      submitter: msg.sender,
      email: _email,
      rating: _rating,
      comments: _comments,
      timestamp: block.timestamp
    }));
    emit FormSubmitted(msg.sender, _email, _rating, _comments, block.timestamp);
  }

  function getSubmissionCount() public view returns (uint256) {
    return submissions.length;
  }

  function getLastSubmission()
    public
    view
    returns (address, string memory, uint256, string memory, uint256)
  {
    require(submissions.length > 0, "No submissions yet");
    FormSubmission memory latest = submissions[submissions.length - 1];
    return (
      latest.submitter,
      latest.email,
      latest.rating,
      latest.comments,
      latest.timestamp
    );
  }
}