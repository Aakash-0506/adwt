db.Competition.aggregate([
  { $lookup: {
      from: "Participation",
      localField: "competition_id",
      foreignField: "competition_id",
      as: "entries"
  }},
  { $project: {
      _id: 0, competition_name: 1,
      students: { $size: { $setUnion: ["$entries.student_id", []] } }
  }},
  { $facet: {
      byCompetition: [{ $sort: { competition_name: 1 } }],
      overall: [{ $group: { _id: null, average: { $avg: "$students" } } }]
  }}
]);