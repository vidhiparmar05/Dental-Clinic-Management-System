using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Profile;

public partial class AdminPages_ViewPatientsProfile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            PopulateGridView();
        }
    }

    private void PopulateGridView()
    {
        GridView1.DataSource = GetAllUserData();
        GridView1.DataBind();
    }

    private List<UserData> GetAllUserData()
    {
        List<UserData> userDataList = new List<UserData>();
        ProfileInfoCollection profiles = ProfileManager.GetAllProfiles(ProfileAuthenticationOption.All);

        foreach (ProfileInfo profile in profiles)
        {
            string userName = profile.UserName;
            ProfileBase userProfile = ProfileBase.Create(userName);

            UserData userData = new UserData
            {
                UserName = userName,
                FirstName = userProfile.GetPropertyValue("fn") as string,
                LastName = userProfile.GetPropertyValue("ln") as string,
                ContactNo = userProfile.GetPropertyValue("contactNo") as string,
                Gender = userProfile.GetPropertyValue("gender") as string,
                DateOfBirth = userProfile.GetPropertyValue("dob") as string
            };

            userDataList.Add(userData);
        }

        return userDataList;
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "SelectUser")
        {
            string userName = e.CommandArgument.ToString();
            ProfileBase userProfile = ProfileBase.Create(userName);

            List<UserData> userDataList = new List<UserData>
            {
                new UserData
                {
                    UserName = userName,
                    FirstName = userProfile.GetPropertyValue("fn") as string,
                    LastName = userProfile.GetPropertyValue("ln") as string,
                    ContactNo = userProfile.GetPropertyValue("contactNo") as string,
                    Gender = userProfile.GetPropertyValue("gender") as string,
                    DateOfBirth = userProfile.GetPropertyValue("dob") as string
                }
            };

            DataList1.DataSource = userDataList;
            DataList1.DataBind();
        }
    }

    public class UserData
    {
        public string UserName { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string ContactNo { get; set; }
        public string Gender { get; set; }
        public string DateOfBirth { get; set; }
        // Add other properties as needed
    }
}