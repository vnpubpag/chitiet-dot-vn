<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc-09-3-TNCN">	
          <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table class="tb_header">
			
			<!-- mới -->
			<tr>
            <td class="align-c" colspan="3" style="width:80%">
                <b>PHỤ LỤC</b>
            </td>
            <td style="width:17% vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                        <br/>(<i>
                            <xsl:value-of select="$moTaBieuMau"/>
                        </i>)
                    </div>
                </div>	
            </td>
			 
        </tr>
		 <tr>
                <td class="bketitle" colspan="3">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle" colspan="3">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c" colspan="3">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="3">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[02] Tên người nộp thuế: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                    <tr>
                    <td class="align-l">
                        <b>[04]</b> Họ và tên vợ (chồng) nếu có:  <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PL09-3_TNCN/ct04"/>
                    </td>
                </tr>
                     <tr>
                    <td class="align-l">
                        <b>[05]</b> Mã số thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PL09-3_TNCN/ct05"/>
                    </td>
                </tr>
                      <tr>
                    <td class="align-l">
                        <b>[06]</b> Số CMND/ Số hộ chiếu vợ (chồng): <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PL09-3_TNCN/ct06"/>
                    </td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[07] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[08]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[07] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[08]</b> Mã số thuế: </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
			
	<!--start phu luc 09_3/PL-TNCN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL09-3_TNCN">	
		<xsl:variable name="pl03" select="HSoThueDTu/HSoKhaiThue/PLuc/PL09-3_TNCN"/>
			<xsl:call-template name="tkhaiHeader-pluc-09-3-TNCN">
		<xsl:with-param name="mauTKhai" select="'09-3/PL-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'GIẢM TRỪ GIA CẢNH CHO NGƯỜI PHỤ THUỘC'"/>
		<xsl:with-param name="ghiChuPL" select="'(theo tờ khai quyết toán thuế thu nhập cá nhân mẫu số 09/KK-TNCN)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
			  	<table class="tkhai_table">
						<tr class="tkhaiheader">
						     <td class="align-l" colspan="9">I. Người phụ thuộc đã có MST/CMND/Hộ chiếu</td>
					     </tr>
					     <tr class="tkhaiheader">
							   <td class="align-c" rowspan="2">STT</td>
							 <td class="align-c" rowspan="2">Họ và tên</td>
							 <td class="align-c" rowspan="2">Ngày sinh</td>
							 <td class="align-c" rowspan="2">Mã số thuế </td>
							<td class="align-c" rowspan="2">Quốc tịch</td>
							 <td class="align-c" rowspan="2">Số CMND/ Hộ chiếu</td>
							 <td class="align-c" rowspan="2">Quan hệ với người nộp thuế</td>
							 <td class="align-c" colspan="2">Thời gian được tính giảm trừ trong năm</td>
							</tr>
							<tr class="tkhaiheader">
							 <td class="align-c">Từ tháng</td>
							 <td class="align-c">Đến tháng</td>
							</tr>
							<tr class="tkhaiheader">
	  	                    <td class="align-c">[09]</td>
							<td class="align-c">[10]</td>
							<td class="align-c">[11]</td>
							<td class="align-c">[12]</td>
							<td class="align-c">[13]</td>
							<td class="align-c">[14]</td>
							<td class="align-c">[15]</td>
							<td class="align-c">[16]</td>
							<td class="align-c">[17]</td>
							</tr>
						   <xsl:for-each select="$pl03/NPTCoMST/CTietNPTCoMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct10"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct11, 'dd/mm/yyyy')"/></td>
						    <td class="align-c"><xsl:value-of select="ct12"/></td>
							 <td class="align-l"><xsl:value-of select="ct13"/></td>
							 <td class="align-l"><xsl:value-of select="ct14"/></td>
						    <td class="align-l"><xsl:value-of select="ct15"/></td>
						    <td class="align-l"><xsl:value-of select="ThoiGianGiamTru/ct16"/></td>
						    <td class="align-l"><xsl:value-of select="ThoiGianGiamTru/ct17"/></td>						 
							</tr>
							</xsl:for-each>
					   </table>
					   <table class="tkhai_table">
							<tr class="tkhaiheader">
						     <td class="align-l" colspan="13">II. Người phụ thuộc chưa có MST/CMND/Hộ chiếu</td>
						     </tr>
							<tr class="tkhaiheader">
							 <td class="align-c" rowspan="3">STT</td>
							 <td class="align-c" rowspan="3">Họ và tên</td>
							 <td class="align-c" colspan="7">Thông tin trên giấy khai sinh</td>
							<td class="align-c" rowspan="3">Quốc tịch</td>
							 <td class="align-c" rowspan="3">Quan hệ với người nộp thuế</td>
							 <td class="align-c" colspan="2">TThời gian được tính giảm trừ trong năm</td>
							</tr>
							<tr class="tkhaiheader">
							 <td class="align-c" rowspan="2">Ngày sinh</td>
							 <td class="align-c" rowspan="2">Số</td>
				     		 <td class="align-c" rowspan="2">Quyển số</td>
							 <td class="align-c" colspan="4">Nơi đăng ký</td>
							 <td class="align-c" rowspan="2">Từ tháng</td>
				     		 <td class="align-c" rowspan="2">Đến tháng</td>							 
							</tr>
							<tr class="tkhaiheader">
							 <td class="align-c">Quốc gia</td>
							 <td class="align-c">Tỉnh/ Thành phố</td>
				     		 <td class="align-c">Quận/Huyện</td>
							 <td class="align-c">Phường/Xã</td>
							</tr>							
							<tr class="tkhaiheader">
	  	                    <td class="align-c">[18]</td>
							<td class="align-c">[19]</td>
							<td class="align-c">[20]</td>
							<td class="align-c">[21]</td>
							<td class="align-c">[22]</td>
							<td class="align-c">[23]</td>
							<td class="align-c">[24]</td>
							<td class="align-c">[25]</td>
							<td class="align-c">[26]</td>
							<td class="align-c">[27]</td>
							<td class="align-c">[28]</td>
							<td class="align-c">[29]</td>
							<td class="align-c">[30]</td>							
							</tr>
						   <xsl:for-each select="$pl03/NPTChuaCoMST/CTietNPTChuaCoMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct19"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ThongTinGKS/ct20, 'dd/mm/yyyy')"/></td>
						     <td class="align-l"><xsl:value-of select="ThongTinGKS/ct21"/></td>
							 <td class="align-l"><xsl:value-of select="ThongTinGKS/ct22"/></td>
							 <td class="align-l"><xsl:value-of select="ThongTinGKS/NoiDangKy/ct23"/></td>
						    <td class="align-l"><xsl:value-of select="ThongTinGKS/NoiDangKy/ct24"/></td>
						    <td class="align-l"><xsl:value-of select="ThongTinGKS/NoiDangKy/ct25"/></td>
						    <td class="align-l"><xsl:value-of select="ThongTinGKS/NoiDangKy/ct26"/></td>
					  	  <td class="align-l"><xsl:value-of select="ct27"/></td>
						    <td class="align-l"><xsl:value-of select="ct28"/></td>
						    <td class="align-l"><xsl:value-of select="ThoiGianGiamTru/ct29"/></td>
						    <td class="align-l"><xsl:value-of select="ThoiGianGiamTru/ct30"/></td>							 
							</tr>
							</xsl:for-each>	
						   </table>	   	
 						
                        </div>
					</div>
<table style="page-break-inside: avoid;" width="100%">
<tr>
<td>					
			<xsl:call-template name="tkhaiFooter"/>	
	<div id="sigDiv"/>
</td>
</tr>
</table>			
			</xsl:if>		   
	</xsl:template>		
</xsl:stylesheet>