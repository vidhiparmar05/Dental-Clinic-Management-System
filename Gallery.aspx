<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/MasterPageeee.master" AutoEventWireup="true" CodeFile="Gallery.aspx.cs" Inherits="Gallery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style46
        {
            height: 134px;
            width: 1383px;
        }
        .style47
        {}
        .style48
        {}
        .style49
        {
            width: 1383px;
        }
        .style49 td 
        {
           vertical-align: top;
        }
        .modal 
        {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: #CCFFFF;
            margin-top:100px;
        }
        .close 
       {
           position: absolute;
           top: 15px;
           right: 200px;
           font-size: 40px;
           font-weight: bold;
           color: #336699;
           cursor: pointer;
        }
      .modal-content {
        margin: auto;
        display: flex;
        justify-content: center;
        max-width: 80%;
        max-height: 80%;
        }
        .thumbnail {
    margin:2px 0;
}
        .style50
        {
            height: 769px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        SelectCommand="SELECT [Imgurl] FROM [Gallery]"></asp:SqlDataSource>

    <table class="style41 style50">
        <tr>
            <td class="style46">
            </td>
        </tr>
        <tr>
            <td class="style49">
            <div id="galleryContainer">
                <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" 
                    CssClass="style47 style48" Width="1069px" RepeatColumns="3" 
                    RepeatDirection="Horizontal" Height="419px">
                    <ItemTemplate>
                        <asp:HyperLink ID="ImageLink" runat="server" NavigateUrl='<%# Eval("Imgurl","~/VisitorPages/img my web/{0}") %>' onclick="return openModal(this);">
                          <asp:Image ID="ImageThumbnail" runat="server" ImageUrl='<%# Eval("Imgurl","~/VisitorPages/img my web/{0}") %>' CssClass="thumbnail" Height="300px" Width="400px" />
                      </asp:HyperLink>
                        <br />
                        <br />
                    </ItemTemplate>
                </asp:DataList>
                </div>
            </td>
        </tr>
    </table>
    <div id="myModal" class="modal" onclick="closeModal()">
    <span class="close">&times;</span>
    <div class="modal-content">
        <img id="modalImage" src="" onclick="closeModal()" />
    </div>
</div>
   <script>
       function openModal(element) {
           var modal = document.getElementById("myModal");
           var modalImage = document.getElementById("modalImage");
           modalImage.src = element.href;
           modal.style.display = "block";
           return false;
       }

       function closeModal() {
           var modal = document.getElementById("myModal");
           modal.style.display = "none";
       }

       window.onclick = function (event) {
           var modal = document.getElementById("myModal");
           if (event.target == modal) {
               closeModal();
           }
       }
</script>
 </asp:Content>
         


