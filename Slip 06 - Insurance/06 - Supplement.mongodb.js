use("InsuranceDB");
db.Customer.aggregate([
  { $lookup: {
      from: "Policy",
      localField: "policy_ids",
      foreignField: "policy_id",
      as: "policies"
  }},
  { $match: { "policies.policy_type": "Half Yearly" } },
  { $count: "customers" }
]);