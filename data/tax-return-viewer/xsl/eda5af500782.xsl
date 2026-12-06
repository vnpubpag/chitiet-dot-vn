<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
<!--start phu luc PL03_3A_TNDN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL03_3A_TNDN">	
			<xsl:variable name="pl03-3a_tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PL03_3A_TNDN"/>
				<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'03-3A/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'THUẾ THU NHẬP DOANH NGHIỆP ĐƯỢC ƯU ĐÃI'"/>
       <xsl:with-param name="tenPL1" select="'Đối với cơ sở kinh doanh thành lập mới từ dự án đầu tư, cơ sở kinh doanh di chuyển địa điểm, dự án đầu tư mới và dự án đầu tư đặc biệt quan trọng'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>				
					<div class="ndungtkhai_div">	
		             <div class="content">	
		             	
		             	  <xsl:for-each select="$pl03-3a_tndn/NoiDungPL03_3A">
		             	  <table>
							<xsl:variable name="currentRows" select="position()"/>
						    <tr>
						      <td class="align-l"><b><u> A. Xác định điều kiện và mức độ ưu đãi thuế </u></b> </td>
						    </tr>
				
						    <tr>
					          <td class="align-l"><b><u> 1. Điều kiện ưu đãi. </u></b></td>
							</tr>
					
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai1 = 'true' "> [x] </xsl:if> 
             				   <xsl:if test="dieuKienUuDai1 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai1 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai1 = '0'">[]</xsl:if> Doanh nghiệp sản xuất mới thành lập từ dự án đầu tư.</td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai2 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai2 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai2 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai2 = '0'">[]</xsl:if> Doanh nghiệp di chuyển địa điểm ra khỏi đô thị theo quy hoạch đã được cơ quan có thẩm quyền phê duyệt.</td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai3 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai3 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai3 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai3 = '0'">[]</xsl:if> Doanh nghiệp mới thành lập từ dự án đầu tư hoặc dự án đầu tư mới  vào ngành nghề, lĩnh vực ưu đãi đầu tư. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai4 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai4 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai4 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai4 = '0'">[]</xsl:if> Doanh nghiệp mới thành lập từ dự án đầu tư hoặc dự án đầu tư mới  vào ngành nghề, lĩnh vực đặc biệt ưu đãi đầu tư. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai5 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai5 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai5 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai5 = '0'">[]</xsl:if> Doanh nghiệp mới thành lập từ dự án đầu tư hoặc dự án đầu tư mới vào địa bàn thuộc Danh mục địa bàn có điều kiện kinh tế - xã hội khó khăn. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai6 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai6 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai6 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai6 = '0'">[]</xsl:if> Doanh nghiệp mới thành lập từ dự án đầu tư hoặc dự án đầu tư mới  vào địa bàn thuộc Danh mục địa bàn có điều kiện kinh tế - xã hội đặc biệt khó khăn, khu kinh tế, khu công nghệ cao. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai7 = 'true' "> [x]  </xsl:if>  <xsl:if test="dieuKienUuDai7 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai7 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai7 = '0'">[]</xsl:if> Doanh nghiệp thành lập mới trong lĩnh vực xã hội hoá hoặc có thu nhập từ hoạt động xã hội hoá. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai8 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai8 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai8 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai8 = '0'">[]</xsl:if> Dự án đầu tư đặc biệt quan trọng. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai9 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai9 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai9 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai9 = '0'">[]</xsl:if> Hợp tác xã dịch vụ nông nghiệp; Quỹ tín dụng nhân dân; Tổ chức tài chính vi mô; Cơ quan xuất bản. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai10 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai10 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai10 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai10 = '0'">[]</xsl:if> Ưu đãi theo Giấy phép đầu tư, Giấy chứng nhận ưu đãi đầu tư. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDai11 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDai11 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDai11 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDai11 = '0'">[]</xsl:if> Ưu đãi khác </td>
			                </tr>
			                <tr>
						      <td class="align-l"><b><u>2. Mức độ ưu đãi thuế:</u></b> </td>
						    </tr>
	
						    <tr>
						      <td class="align-l">2.1- Thuế suất thuế thu nhập doanh nghiệp ưu đãi: <span class="number"><xsl:value-of select="mucDoUuDai"/></span> %</td>
						    </tr>
						    <tr>
						      <td class="align-l">2.2- Thời hạn áp dụng thuế suất ưu đãi <xsl:value-of select="thoiHanUuDai"/> năm, kể từ năm <xsl:value-of select="namBatDauUuDai"/></td>
						    </tr>
						    <tr>
						      <td class="align-l">2.3- Thời gian miễn thuế <xsl:value-of select="namMienThueBD"/> năm, kể từ năm <xsl:value-of select="namMienThueKT"/></td>
						    </tr>
						    <tr>
						      <td class="align-l">2.4- Thời gian giảm 50% số thuế phải nộp: <xsl:value-of select="namPNop50Thue"/> năm, kể từ năm <xsl:value-of select="namKTNop50Thue"/></td>
						    </tr>
   						    <tr>
						      <td class="align-l"><b><u> B. Xác định số thuế được ưu đãi: </u></b> </td>
						    </tr>
						    <table>
   						       <tr>
						         <td class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></td>
						       </tr><br/>	
							</table>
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
							   <td class="align-c"><b>3</b></td>
							   <td class="align-l"><b>Xác định số thuế TNDN chênh lệch do doanh nghiệp hưởng thuế suất ưu đãi </b></td>
							   <td/>
							   <td/>							   
						   </tr>
						   <tr>
							   <td class="align-c">3.1</td>
							   <td class="align-l">Tổng thu nhập tính thuế được hưởng thuế suất ưu đãi</td>
							   <td class="align-c">[1]</td>
							   <td class="number align-r"><xsl:value-of select="ct1"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">3.2</td>
							   <td class="align-l">Thuế TNDN tính theo thuế suất ưu đãi</td>
							   <td class="align-c">[2]</td>
							   <td class="number align-r"><xsl:value-of select="ct2"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">3.3</td>
							   <td class="align-l">Thuế TNDN tính theo thuế suất không phải thuế suất ưu đãi</td>
							   <td class="align-c">[3]</td>
							   <td class="number align-r"><xsl:value-of select="ct3"/></td>
						   </tr>
						   <tr>
							   <td class="align-c"><b>3.4</b></td>
							   <td class="align-l"><b>Thuế TNDN chênh lệch ([4] = [3] - [2]) </b></td>
							   <td class="align-c"><b>[4]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="ct4"/></b></td>
						   </tr>
						   <tr>
							   <td class="align-c"><b>4</b></td>
							   <td class="align-l"><b> Xác định số thuế được miễn, giảm trong kỳ tính thuế: </b></td>  
							   <td/>
							   <td/>
						   </tr>
						   <tr>
							   <td class="align-c">4.1</td>
							   <td class="align-l">Tổng thu nhập tính thuế được miễn thuế hoặc giảm thuế</td>
							   <td class="align-c">[5]</td>
							   <td class="number align-r"><xsl:value-of select="ct5"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">4.2</td>
							   <td class="align-l">Thuế suất thuế TNDN ưu đãi áp dụng (%)</td>
							   <td class="align-c">[6]</td>
							   <td class="number align-r"><xsl:value-of select="ct6"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">4.3</td>
							   <td class="align-l">Thuế thu nhập doanh nghiệp phải nộp</td>
							   <td class="align-c">[7]</td>
							   <td class="number align-r"><xsl:value-of select="ct7"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">4.4</td>
							   <td class="align-l">Tỷ lệ thuế TNDN được miễn hoặc giảm (%)</td>
							   <td class="align-c">[8]</td>
							   <td class="number align-r"><xsl:value-of select="ct8"/></td>
						   </tr>
						   <tr>
							   <td class="align-c"><b>4.5</b></td>
							   <td class="align-l"><b>Thuế Thu nhập doanh nghiệp được miễn, giảm</b></td>
							   <td class="align-c">[9]</td>
							   <td class="number align-r"><xsl:value-of select="ct9"/></td>
						   </tr>
					   </table>
				       <br/>
				         </table>	
				       </xsl:for-each>
                    					   
                </div>
			</div>
					<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		
			<xsl:call-template name="tkhaiFooter"/>	
			<div><i><u><b>Ghi chú:</b></u> - TNDN: thu nhập doanh nghiệp.</i></div>
						<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
<!--end phu luc PL03_3A_TNDN-->
	   
	</xsl:template>		
</xsl:stylesheet>