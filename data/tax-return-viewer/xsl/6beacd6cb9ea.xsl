<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table style="width:100%">
			
			<!-- mới -->
			<tr>
            <td class="align-c" style="width:80%">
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
                <td class="bketitle">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="2">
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
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: </td>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 140/2012/TT-BTC ngày 21/8 /2012  của Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
			
	<!--start phu luc 27MT-TNCN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL27MGT-TNCN">	
		<xsl:variable name="pl27mgt" select="HSoThueDTu/HSoKhaiThue/PLuc/PL27MGT-TNCN"/>
			<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'27/MGT-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'MIỄN  THUẾ THU NHẬP CÁ NHÂN'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Bảng kê mẫu số 05A/BK-TNCN ban hành kèm theo Thông tư số 28/2011/TT-BTC ngày 28/02/2011 của Bộ Tài chính)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
				<div class="align-r"><i>Đơn vị tiền: đồng Việt Nam</i></div>
						 	<table class="tkhai_table">
						<tr class="tkhaiheader">
							 <td class="align-c" rowspan="2">STT</td>
							 <td class="align-c" rowspan="2">Họ và tên</td>
							 <td class="align-c" rowspan="2">Mã số thuế</td>
							 <td class="align-c" rowspan="2">Số CMND/Hộ chiếu</td>
							 <td class="align-c" rowspan="2">Thu nhập chịu thuế</td>
							 <td class="align-c" rowspan="2">Số thuế TNCN đã khấu trừ</td>
							 <td class="align-c" colspan="3">Chi tiết kết quả quyết toán thay cho cá nhân nộp thuế</td>
							</tr>
							<tr class="tkhaiheader">
							 <td class="align-c">Tổng số thuế TNCN phải nộp</td>
							 <td class="align-c">Tổng số thuế TNCN được miễn </td>
                                           <td class="align-c">Tổng số thuế  TNCN còn phải nộp sau khi miễn</td>
							</tr>
							<tr class="tkhaiheader">
							<td class="align-c">[06]</td>
							<td class="align-c">[07]</td>
							<td class="align-c">[08]</td>
							<td class="align-c">[09]</td>
							<td class="align-c">[10]</td>
							<td class="align-c">[11]</td>
							<td class="align-c">[12]</td>
							<td class="align-c">[13]</td>
							<td class="align-c">[14]</td>
							</tr>
						   <xsl:for-each select="$pl27mgt/CHITIETMIENGIAMTHUETNCN/chiTietChiTieuMGiamThueTNCN">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct07"/></td>
							 <td class="align-c"><xsl:value-of select="ct08"/></td>
							 <td class="align-r"><xsl:value-of select="ct09"/></td>
                                           <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							</tr>
							</xsl:for-each>
						<tr>
							 <td colspan="4" class="align-c"><b>Tổng</b></td>
							 <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl27mgt/ct15)"/></b></td>
							 <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl27mgt/ct16)"/></b></td>
							 <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl27mgt/ct17)"/></b></td>
							 <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl27mgt/ct18)"/></b></td>
                                          <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl27mgt/ct19)"/></b></td>
							</tr>
						   </table>
					</div>
					</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>						
			<xsl:call-template name="tkhaiFooter"/>	
			<div class="align-l"><b>Ghi chú:</b></div>
			<div class="align-l">[07] Họ và tên: là họ tên của những cá nhân có thu nhập tính thuế từ tiền lương, tiền công ở bậc 1 và uỷ quyền cho cơ quan chi trả quyết toán thay.</div>
			<div class="align-l">[10] Thu nhập tính thuế: là thu nhập tính thuế của những cá nhân có thu nhập tính thuế từ tiền lương, tiền công ở bậc 1 và uỷ quyền cho cơ quan chi trả quyết toán thay theo Bảng kê mẫu số 05A/BK-TNCN. (Thu nhập tính thuế nhỏ hơn hoặc bằng 60 triệu đồng/năm).</div>
			<div class="align-l">[12] Tổng số thuế TNCN phải nộp: là tổng số thuế phải nộp trước khi trừ số thuế được miễn theo Nghị quyết số 29/2012/QH13.</div>
			<div class="align-l">[13] Tổng số thuế TNCN được miễn: là tổng số thuế được miễn cả năm đối với cá nhân thu nhập tính thuế từ tiền lương, tiền công ở bậc 1 Biểu thuế luỹ tiến từng phần được xác định như sau:
Số thuế được miễn	=	(Thu nhập tính thuế cả năm 2012 ở bậc 1 x	Thuế suất theo Biểu thuế luỹ tiến từng phần)/12 tháng x 6 tháng</div>
			<div class="align-l">[14] Tổng số thuế TNCN còn phải nộp sau khi miễn = [12] -  [13]</div>
<div id="sigDiv"/>
</td>
</tr>
</table>			

		</xsl:if>
	<!--end phu luc 27MT-TNCN-->
	</xsl:template>		
</xsl:stylesheet>