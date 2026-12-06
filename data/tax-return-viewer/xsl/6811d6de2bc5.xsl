<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-DK4">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
	
        <div class="header_div">			
            <table class="tb_header">						
                 <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
                </tr>
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[05] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[12] </b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/ct12"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[13] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> X </xsl:if>]: 
                                            <xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> 
                                                <xsl:value-of select="$tkchinh/tenDonViUyQuyen"/> 
                                            </xsl:if> 
                                            <xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> 
                                                <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/> 
                                            </xsl:if>
                                        </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[14] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[15]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[16]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[17] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[18]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[19]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[20]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[21] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[13] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> X </xsl:if>]: 
                                            <xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> 
                                                <xsl:value-of select="$tkchinh/tenDonViUyQuyen"/> 
                                            </xsl:if> 
                                            <xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> </xsl:if>
                                        </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[14] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[15]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[16]</b> Quận/Huyện:
                                    </td>
                                    <td colspan="2">
                                        <b>[17] </b>Tỉnh/Thành phố:
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[18]</b> Điện thoại: 
                                    </td>
                                    <td>
                                        <b>[19]</b> Fax: 
                                    </td>
                                    <td>
                                        <b>[20]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[21] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:  
                                    </td>
                                    <td colspan="2"> Ngày:
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
						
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
		 <xsl:call-template name="tkhaiHeader-DK4">
		<xsl:with-param name="mauTKhai" select="'01/BCTL-DK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	 </xsl:call-template>

		<div class="ndungtkhai_div">
		<div class="content">
		 <table class="tkhai_table">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
				<td class="align-c" rowspan="2"><b>Nội dung</b></td>
				<td class="align-c" rowspan="2"><b>Đơn vị tính</b></td>
				<td class="align-c" colspan="4"><b>Sản phẩm</b></td>
			 </tr> 
			<tr>
				<td class="align-c"><b>Dầu thô</b></td>
				<td class="align-c"><b>Condensate</b></td>
				<td class="align-c"><b>Khí thiên nhiên</b></td>
				<td class="align-c"><b>Ghi chú</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
				<td class="align-c"><b>(6)</b></td>
				<td class="align-c"><b>(7)</b></td>
			 </tr>
			 <tr>
				<td class="align-c">1</td>
				<td class="align-l">Sản lượng dầu khí dự kiến khai thác trong năm</td>
				<td class="align-c"/>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-l"/>
			 </tr>
			 <tr>
				<td class="align-c"/>
				<td class="align-l"> - Tính theo thùng</td>
				<td class="align-c">thùng</td>
				<td class="number align-r" id="abc"><xsl:value-of select="$tkchinh/CT1/TinhTheoThung/dauTho_11"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT1/TinhTheoThung/condensate_11"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT1/TinhTheoThung/khiThienNhien_11"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT1/TinhTheoThung/ghiChu_11"/></td>
			 </tr>
			 <tr>
				<td class="align-c"/>
				<td class="align-l"> - Tính theo m3</td>
				<td class="align-c">m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT1/TinhTheom3/dauTho_12"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT1/TinhTheom3/condensate_12"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT1/TinhTheom3/khiThienNhien_12"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT1/TinhTheom3/ghiChu_12"/></td>
			 </tr>
			 <tr>
				<td class="align-c">2</td>
				<td class="align-l"> Tổng số ngày khai thác dầu khí trong năm</td>
				<td class="align-c">ngày</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT2/dauTho_2"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT2/condensate_2"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT2/khiThienNhien_2"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT2/ghiChu_2"/></td>
			 </tr>
			 <tr>
				<td class="align-c">3</td>
				<td class="align-l"> Sản lượng khai thác bình quân ngày</td>
				<td class="align-c"/>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-l"/>
			 </tr>
			 <tr>
				<td class="align-c"/>
				<td class="align-l">  - Tính theo thùng/ngày</td>
				<td class="align-c">thùng/ngày</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT3/TinhTheoThung/dauTho_31"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT3/TinhTheoThung/condensate_31"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT3/TinhTheoThung/khiThienNhien_31"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT3/TinhTheoThung/ghiChu_31"/></td>
			 </tr>
			 <tr>
				<td class="align-c"/>
				<td class="align-l"> - Tính theo m3/ngày</td>
				<td class="align-c">m3/ngày</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT3/TinhTheom3/dauTho_32"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT3/TinhTheom3/condensate_32"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT3/TinhTheom3/khiThienNhien_32"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT3/TinhTheom3/ghiChu_32"/></td>
			 </tr>
			 <tr>
				<td class="align-c">4</td>
				<td class="align-l">Tỷ lệ thuế tài nguyên tạm nộp </td>
				<td class="align-c">%</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT4/dauTho_4"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT4/condensate_4"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT4/khiThienNhien_4"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT4/ghiChu_4"/></td>
			 </tr>
			 <tr>
				<td class="align-c">5</td>
				<td class="align-l">Tỷ lệ thuế xuất khẩu tạm nộp </td>
				<td class="align-c">%</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT5/dauTho_5"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT5/condensate_5"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT5/khiThienNhien_5"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT5/ghiChu_5"/></td>
			 </tr>
			 <tr>
				<td class="align-c">6</td>
				<td class="align-l">Tỷ lệ thuế thu nhập doanh nghiệp tạm nộp đối với trường hợp bán trong nước</td>
				<td class="align-c">%</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT6/dauTho_6"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT6/condensate_6"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT6/khiThienNhien_6"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT6/ghiChu_6"/></td>
			 </tr>
			 <tr>
				<td class="align-c">7</td>
				<td class="align-l">Tỷ lệ thuế thu nhập doanh nghiệp tạm nộp đối với trường hợp xuất khẩu</td>
				<td class="align-c">%</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT7/dauTho_7"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT7/condensate_7"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/CT7/khiThienNhien_7"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/CT7/ghiChu_7"/></td>
			 </tr>
		</table>	 
			</div>
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  			
			<xsl:call-template name="tkhaiFooter"/>	
<div id="sigDiv"/>
</td>
</tr>
</table>			

	</xsl:template>		
</xsl:stylesheet>