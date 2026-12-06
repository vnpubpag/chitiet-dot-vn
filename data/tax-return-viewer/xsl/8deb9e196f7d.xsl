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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 28/2011/TT-BTC ngày 28/02/2011 của Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	
<!--start phu luc 03_1A_TNDN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL03_1A_TNDN">	
			<xsl:variable name="pl03-1a_tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PL03_1A_TNDN"/>
			<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'03-1A/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH'"/>
<xsl:with-param name="tenPL1" select="'Dành cho người nộp thuế thuộc các ngành sản xuất, thương mại, dịch vụ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>			
					<div class="ndungtkhai_div">	
					<div class="content">
						<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						<table class="tkhai_table">
							 <tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Chỉ tiêu</b></td>
							   <td class="align-c"><b>Mã chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
							 </tr>
							 <tr>
							   <td class="align-c">(1)</td>
							   <td class="align-c">(2)</td>
							   <td class="align-c">(3)</td>
							   <td class="align-c">(4)</td>
							 </tr>
							 <tr>
							   <td/>
							   <td class="align-l"><b>Kết quả kinh doanh ghi nhận theo báo cáo tài chính.</b></td>
							   <td/>
							   <td/>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>1</b></td>
							   <td class="align-l"><b>Doanh thu bán hàng và cung cấp dịch vụ.</b></td>
							   <td class="align-c"><b>[01]</b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl03-1a_tndn/ct01)"/></b></td>
							 </tr>  
							 <tr>
							   <td/>
							   <td class="align-l">Trong đó: - Doanh thu bán hàng hoá, dịch vụ xuất khẩu</td>
							   <td class="align-c">[02]</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl03-1a_tndn/ct02)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>2</b></td>
							   <td class="align-l"><b>Các khoản giảm trừ doanh thu ([03]=[04]+[05]+[06]+[07])</b></td>
							   <td class="align-c"><b>[03]</b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl03-1a_tndn/ct03)"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c">a</td>
							   <td class="align-l">Chiết khấu thương mại</td>
							   <td class="align-c">[04]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct04"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">b</td>
							   <td class="align-l">Giảm giá hàng bán</td>
							   <td class="align-c">[05]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct05"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">c</td>
							   <td class="align-l">Giá trị hàng bán bị trả lại</td>
							   <td class="align-c">[06]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct06"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">d</td>
							   <td class="align-l">Thuế tiêu thụ đặc biệt, thuế xuất khẩu, thuế giá trị gia tăng theo phương pháp trực tiếp phải nộp</td>
							   <td class="align-c">[07]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct07"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>3</b></td>
							   <td class="align-l"><b>Doanh thu hoạt động tài chính</b></td>
							   <td class="align-c"><b>[08]</b></td>
							   <td class="align-r"><b class="number"><xsl:value-of select="$pl03-1a_tndn/ct08"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>4</b></td>
							   <td class="align-l"><b>Chi phí sản xuất, kinh doanh hàng hoá, dịch vụ ([09]=[10]+[11]+[12])</b></td>
							   <td class="align-c"><b>[09]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct09"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c">a</td>
								<td class="align-l">Giá vốn hàng hóa</td>
							   <td class="align-c">[10]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct10"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">b</td>
							   <td class="align-l">Chi phí bán hàng</td>
							   <td class="align-c">[11]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct11"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">c</td>
							   <td class="align-l">Chi phí quản lý doanh nghiệp</td>
							   <td class="align-c">[12]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct12"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>5</b></td>
							   <td class="align-l"><b>Chi phí tài chính</b></td>
							   <td class="align-c"><b>[13]</b></td>
							   <td class="align-r"><b class="number"><xsl:value-of select="$pl03-1a_tndn/ct13"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"/>
							   <td class="align-l">Trong đó: Chi phí lãi tiền vay dùng cho sản xuất, kinh doanh</td>
							   <td class="align-c">[14]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct14"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>6</b></td>
							   <td class="align-l"><b>Lợi nhuận thuần từ hoạt động kinh doanh ([15]=[01]-[03]+[08]-[09]-[13])</b></td>
							   <td class="align-c"><b>[15]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct15"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>7</b></td>
							   <td class="align-l"><b>Thu nhập khác</b></td>
							   <td class="align-c"><b>[16]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct16"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>8</b></td>
							   <td class="align-l"><b>Chi phí khác</b></td>
							   <td class="align-c"><b>[17]</b></td>
							   <td class="align-r"><b class="number"><xsl:value-of select="$pl03-1a_tndn/ct17"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>9</b></td>
							   <td class="align-l"><b>Lợi nhuận khác ([18] = [16] - [17])</b></td>
							   <td class="align-c"><b>[18]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct18"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>10</b></td>
							   <td class="align-l"><b>Tổng lợi nhuận kế toán trước thuế thu nhập doanh nghiệp ([19] = [15] + [18])</b></td>
							   <td class="align-c"><b>[19]</b></td>
							   <td class="align-r"><b class="number"><xsl:value-of select="$pl03-1a_tndn/ct19"/></b></td>
							 </tr>  
						   </table>
					  </div>
					</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>						
			<xsl:call-template name="tkhaiFooter"/>	
			<div><i><b><u>Ghi chú:</u></b> - Số liệu tại chỉ tiêu [19] của Phụ lục này được ghi vào chỉ tiêu mã số A1 của Tờ khai quyết toán thuế TNDN của cùng kỳ tính thuế. </i></div>
<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
<!--end phu luc 03_1A_TNDN-->	
	   
	</xsl:template>		
</xsl:stylesheet>