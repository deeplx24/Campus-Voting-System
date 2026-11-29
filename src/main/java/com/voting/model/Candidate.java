package com.voting.model;

public class Candidate {
    private int id;
    private String name;
    private String position;
    private int voteCount;
    private int electionId;

    public Candidate() {
    }

    public Candidate(int id, String name, String position, int voteCount, int electionId) {
        this.id = id;
        this.name = name;
        this.position = position;
        this.voteCount = voteCount;
        this.electionId = electionId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public int getVoteCount() {
        return voteCount;
    }

    public void setVoteCount(int voteCount) {
        this.voteCount = voteCount;
    }

    public int getElectionId() {
        return electionId;
    }

    public void setElectionId(int electionId) {
        this.electionId = electionId;
    }
}
