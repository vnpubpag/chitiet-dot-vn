<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeaderGH">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        <div class="header_div">			
            <table class="ttinnnt_table" width="100%">						
                <tr>
            <td style="width:100%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td/>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK"/>
                </div>
            </td>						
        </tr>
        <tr>
			<td class="align-c">Kính gửi: <xsl:value-of select="$tkchinh/KinhGui/tenCQT"/></td>
			</tr>

                
            </table>
            <br/>
            <table class="ttinnnt_table">
                <tr>
                    <td colspan="3">
                        <b>[01] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[02] Mã số thuế: </b>
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[03] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                    </td>
                </tr>

                <tr>
                    <td>
                        <b>[04] </b> Số điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                    </td>
                </tr>
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                                           <b>[05] Tên đại lý thuế (nếu có): </b>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[06] Mã số thuế: </b>
                        </td>
                    </tr>

                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
           
                            <b>[05] Tên đại lý thuế (nếu có): </b>
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[06] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
								
                </xsl:if>
            </table>
        </div>
			
        <div class="giahan_div">	
            <xsl:if test="$ttkthue/TKhaiThue/giaHan">				
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
                    <table class="tb_header">
                        <tr>
                            <td>[X]Gia hạn
                            </td>
                        </tr>
                        <tr>
                            <td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
                            </td>
                        </tr>
                    </table>
                </xsl:if>
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
                    <table class="tb_header">
                        <tr>
                            <td>[]Gia hạn
                            </td>
                        </tr>							
                    </table>
                </xsl:if>
            </xsl:if>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooterGH">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những thông tin đã khai; tôi cam kết nộp đầy đủ số tiền thuế theo thời hạn nộp thuế được gia hạn./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Ký, ghi rõ họ tên; chức vụ và đóng dấu)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
 

	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:call-template name="tkhaiHeaderGH">
		 
		<xsl:with-param name="mauTKhai" select="''"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>  

   
<div class="ndungtkhai_div">
<div class="content">
<div class="align-l"><b>[07] Loại thuế đề nghị gia hạn:</b></div>
<div>Thuế tiêu thụ đặc biệt đối với ô tô sản xuất hoặc lắp ráp trong nước.</div>
 <div class="align-l"><b>[08] Trường hợp được gia hạn:</b></div>
 <div>Doanh nghiệp có hoạt động sản xuất hoặc lắp ráp ô tô trong nước.</div>
   	  
  </div>	
 </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooterGH">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>  
<br/><br/><br/>
</xsl:template>		
</xsl:stylesheet>