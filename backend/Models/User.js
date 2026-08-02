import mongoose from "mongoose";

const sessionSchema = new mongoose.Schema({
  sessionType: {
    type: String,
    enum: ["Morning", "Evening"],
    required: true,
  },

  from: {
    type: String,
    required: true,
  },

  to: {
    type: String,
    required: true,
  },
}, { _id: false });


const workingDaySchema = new mongoose.Schema({
  day: {
    type: String,
    enum: [
      "Saturday",
      "Sunday",
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
    ],
    required: true,
  },

  isAvailable: {
    type: Boolean,
    default: false,
  },

  sessions: {
    type: [sessionSchema],
    default: [],
  },
}, { _id: false });

const userSchema = new mongoose.Schema(
  {
    profileImage: {
  type: String,
  required: true,
  trim: true,
},
    firstName: {
      type: String,
      required: true,
      trim: true,
    },

    lastName: {
      type: String,
      required: true,
      trim: true,
    },

    phoneNumber: {
      type: String,
      required: true,
      unique: true,
      trim: true,
    },

    email: {
      type: String,
      required: true,
      unique: true,
      lowercase: true,
      trim: true,
      match: [/^\S+@\S+\.\S+$/, "Please enter a valid email"],
    },

    password: {
      type: String,
      required: true,
      minlength: 6,
    },

    role: {
      type: String,
      enum: ["doctor", "receptionist"],
      required: true,
      default:"doctor",
    },

    specialty: {
      type: String,
      enum: [
        "internal medicine",
        "obstetrics and gynecology",
        "ophthalmology",
        "orthopedics",
        "dentistry",
      ],
     required:true,
     
    },

    gender: {
      type: String,
      enum: ["male", "female"],
      required: true,
    },

    certificate: {
      type: String,
       required:true,
    },

    otp: {
      type: String,
    },

    otpExpires: {
      type: Date,
    },

    isVerified: {
      type: Boolean,
      default: false,
    },
    jobTitle: {
    type: String,
    required: true,
    enum: ["consultant", "specialist"]
   },
   services: [{
    type: String, 
   required: true, 
   validate: {
    validator: function (value) {
      return value.length > 0;
    },
    message: "Please select at least one service."
  }
}],
about: {
    type: String,
    required: true
},
academicQualification: {
    type: String,
    required: true
},
clinic: {
  clinicName: {
    type: String,
    required: true,
    trim: true,
  },

  governorate: {
    type: String,
    required: true,
    enum: ["Aswan"],
    default: "Aswan",
  },

  city: {
    type: String,
    required: true,
    enum: ["Aswan"],
    default: "Aswan",
  },
  clinicLocation: {
    type: {
      type: String,
      enum: ["Point"],
      default: "Point",
      required: true,
    },
    coordinates: {
      type: [Number],  
      required: true,
    },
  },

  consultationFees: {
    type: Number,
    required: true,
    min: 50,
  },

  clinicMobileNumber: {
    type: String,
    required: true,
    match: /^01[0125][0-9]{8}$/,
  },

  clinicFeatures: {
    type: [String],
    required: true,
    enum: [
      "Elevator",
      "Air Conditioning",
      "Electronic Payment",
      "TV Screen",
    ],
  },

  clinicPhoto: {
    type: String,
    required: true,
    trim:true,
  },
   workingHours: {
    type: [workingDaySchema],
    required:true,
  },
  consultationDuration: {
    type: String,
    required: true,
    enum: [
      "5 min",
      "10 min",
      "15 min",
      "20 min",
      "25 min",
      "30 min",
      "35 min",
      "40 min",
      "45 min",
      "50 min",
      "55 min",
      "60 min",
      "75 min",
      "90 min",
      "105 min",
      "120 min"
    ]
  },

  paymentMethods: {
    type: [String],
    required: true,
    enum: [
      "Cash",
      "Electronic Payment"
    ],
    default: ["Cash"]
  },

  queueSettings: {
    enableVirtualQueue: {
      type: Boolean,
      default: false
    },

    enablePriorityQueue: {
      type: Boolean,
      default: false
    }
  },
},
status:{
type:String,
enum:[
"pending",
"approved",
"rejected"
],
default:"pending"
},
  },  
  {
    timestamps: true,
  }
);

const User = mongoose.model("User", userSchema);

export default User;